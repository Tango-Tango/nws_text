defmodule NwsText.Parser.LineEndings do
  @moduledoc false
  alias NwsText.Parser.CAP.Boundary
  alias NwsText.Parser.{UGC, WMO}

  @header_lines 12

  def normalize_product(raw) do
    {prefix, xml, suffix} = Boundary.split(raw)
    double_spaced? = double_spaced_prefix?(prefix)

    prefix_records = prefix |> records(~r/\r*\n|\r/, 0, 1) |> maybe_collapse(double_spaced?)

    records =
      if xml == nil do
        prefix_records
      else
        xml_start = byte_size(prefix)
        xml_records = records(xml, ~r/\n/, xml_start, next_line(prefix_records, 1))
        after_xml = join(prefix_records, xml_records)

        suffix_records =
          suffix
          |> records(~r/\r*\n|\r/, xml_start + byte_size(xml), next_line(after_xml, 1))
          |> maybe_collapse(double_spaced?)

        join(after_xml, suffix_records)
      end

    build(records, xml)
  end

  def normalize_narrative(text, mode \\ :auto) do
    normalized = normalize_newlines(text)

    case mode do
      :single -> normalized
      :double -> collapse_text(normalized)
      :auto -> if auto_double?(text, normalized), do: collapse_text(normalized), else: normalized
    end
  end

  # -- product records -------------------------------------------------

  defp records(<<>>, _, _, _), do: []

  defp records(piece, regex, base, first_line) do
    matches = Regex.scan(regex, piece, return: :index)

    {recs, pos, line} =
      Enum.reduce(matches, {[], 0, first_line}, fn [{at, size}], {acc, pos, line} ->
        rec = record(piece, base, pos, at, at + size, line, true)
        {[rec | acc], at + size, line + 1}
      end)

    size = byte_size(piece)

    recs =
      if pos < size,
        do: [record(piece, base, pos, size, size, line, false) | recs],
        else: recs

    Enum.reverse(recs)
  end

  defp record(piece, base, start, content_end, line_end, line, terminated) do
    %{
      content: binary_part(piece, start, content_end - start),
      source_line: line,
      byte_start: base + start,
      content_end: base + content_end,
      line_end: base + line_end,
      terminated: terminated
    }
  end

  defp next_line([], default), do: default

  defp next_line(records, _) do
    last = List.last(records)
    if last.terminated, do: last.source_line + 1, else: last.source_line
  end

  defp join([], b), do: b
  defp join(a, []), do: a

  defp join(a, [first | rest] = b) do
    last = List.last(a)

    if last.terminated do
      a ++ b
    else
      merged = %{
        last
        | content: last.content <> first.content,
          content_end: first.content_end,
          line_end: first.line_end,
          terminated: first.terminated
      }

      Enum.drop(a, -1) ++ [merged | rest]
    end
  end

  defp maybe_collapse(records, true), do: collapse_records(records)
  defp maybe_collapse(records, false), do: records

  defp collapse_records([r1, r2 | rest]) do
    if String.trim(r2.content) == "" do
      [%{r1 | line_end: r2.line_end, terminated: true} | collapse_records(rest)]
    else
      [r1 | collapse_records([r2 | rest])]
    end
  end

  defp collapse_records(records), do: records

  defp build(records, xml) do
    working_text =
      records
      |> Enum.map(fn r -> if r.terminated, do: [r.content, "\n"], else: r.content end)
      |> IO.iodata_to_binary()

    line_map =
      records
      |> Enum.with_index(1)
      |> Map.new(fn {r, i} -> {i, r.source_line} end)

    line_map =
      case List.last(records) do
        %{terminated: true} = last -> Map.put(line_map, length(records) + 1, last.source_line + 1)
        _ -> line_map
      end

    line_spans = records |> Enum.map(&{&1.byte_start, &1.content_end, &1.line_end}) |> List.to_tuple()

    %{working_text: working_text, raw_xml: xml, line_map: line_map, line_spans: line_spans}
  end

  # -- product detection -----------------------------------------------

  defp double_spaced_prefix?(prefix) do
    if String.contains?(prefix, "\r") do
      false
    else
      lines = String.split(prefix, "\n")
      header = lines |> Enum.take(@header_lines) |> Enum.map(&strip/1)

      header_signal?(header) or bare_header_signal?(lines, header)
    end
  end

  defp header_signal?(lines), do: wmo_signal_lines?(lines)

  defp bare_header_signal?(lines, header) do
    no_adjacent_non_empty_lines?(lines) and
      header
      |> Enum.chunk_every(5, 1, :discard)
      |> Enum.any?(fn [a, blank, b, blank2, c] ->
        blank == "" and blank2 == "" and header?(a) and UGC.start?(b) and
          not Regex.match?(~r/\d{6}-$/, b) and c != ""
      end)
  end

  # -- narrative detection ---------------------------------------------

  defp normalize_newlines(text) do
    text
    |> String.replace(~r/\r+\n/, "\n")
    |> String.replace("\r", "\n")
  end

  defp collapse_text(text) do
    text |> String.split("\n") |> collapse_lines() |> Enum.join("\n")
  end

  defp collapse_lines([a, b | rest]) do
    if String.trim(b) == "", do: [a | collapse_lines(rest)], else: [a | collapse_lines([b | rest])]
  end

  defp collapse_lines(lines), do: lines

  defp auto_double?(original, normalized) do
    not String.contains?(original, "\r") and no_adjacent_non_empty?(normalized) and
      non_empty_count(normalized) >= 2 and
      (wmo_signal?(normalized) or closed_wrapped_headline?(normalized) or
         (quad_newline_count(normalized) >= 2 and non_empty_count(normalized) >= 5))
  end

  defp quad_newline_count(text), do: length(:binary.matches(text, "\n\n\n\n"))

  defp non_empty_count(text), do: text |> String.split("\n") |> Enum.count(&non_empty?/1)

  defp non_empty?(line), do: String.trim(line) != ""

  defp no_adjacent_non_empty?(text), do: text |> String.split("\n") |> no_adjacent_non_empty_lines?()

  defp no_adjacent_non_empty_lines?(lines) do
    lines
    |> Enum.chunk_every(2, 1, :discard)
    |> Enum.all?(fn [a, b] -> not (non_empty?(a) and non_empty?(b)) end)
  end

  defp wmo_signal?(text), do: text |> String.split("\n") |> Enum.map(&strip/1) |> wmo_signal_lines?()

  defp wmo_signal_lines?(lines) do
    lines
    |> Enum.chunk_every(3, 1, :discard)
    |> Enum.any?(fn [a, blank, b] -> blank == "" and (header_then_awips?(a, b) or preamble_then_header?(a, b)) end)
  end

  defp header_then_awips?(a, b), do: header?(a) and Regex.match?(~r/^[A-Z0-9]{4,6}$/, b)
  defp preamble_then_header?(a, b), do: Regex.match?(~r/^\d{3}$/, a) and header?(b)

  defp header?(line), do: match?({:ok, _}, WMO.parse_header(line))

  defp strip(line), do: line |> String.replace(~r/[[:cntrl:]]/, "") |> String.trim()

  defp closed_wrapped_headline?(text) do
    text
    |> String.split("\n")
    |> tails()
    |> Enum.any?(fn [line | rest] -> unclosed_headline?(line) and closed_from(rest) end)
  end

  defp tails([]), do: []
  defp tails([_ | rest] = list), do: [list | tails(rest)]

  defp closed_from([blank, line | rest]) do
    cond do
      String.trim(blank) != "" or not non_empty?(line) -> false
      String.ends_with?(String.trim(line), "...") -> true
      true -> closed_from(rest)
    end
  end

  defp closed_from(_), do: false

  defp unclosed_headline?(line) do
    line = String.trim(line)

    String.starts_with?(line, "...") and not Regex.match?(~r/^\.+$/, line) and not String.ends_with?(line, "...")
  end
end
