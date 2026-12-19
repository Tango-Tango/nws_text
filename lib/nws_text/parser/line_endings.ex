defmodule NwsText.Parser.LineEndings do
  @moduledoc false
  alias NwsText.Parser.CAP.Boundary
  alias NwsText.Parser.WMO

  def normalize_product(raw) do
    text = normalize_newlines(raw)

    case Boundary.split(text) do
      {text, nil, _} ->
        {if(double_spaced_product?([text]), do: collapse(text), else: text), nil}

      {prefix, xml, suffix} ->
        if double_spaced_product?([prefix, suffix]) do
          {collapse(prefix) <> xml <> collapse(suffix), xml}
        else
          {prefix <> xml <> suffix, xml}
        end
    end
  end

  def normalize_narrative(text) do
    text = normalize_newlines(text)
    if double_spaced_narrative?(text), do: collapse(text), else: text
  end

  defp normalize_newlines(text) do
    text
    |> String.replace(~r/\r+\n/, "\n")
    |> String.replace("\r", "\n")
  end

  defp collapse(text), do: String.replace(text, "\n\n", "\n")

  defp double_spaced_product?(parts) do
    Enum.all?(parts, &no_adjacent_non_empty?/1) and
      parts |> Enum.map(&non_empty_count/1) |> Enum.sum() >= 2 and
      Enum.any?(parts, &(wmo_signal?(&1) or quad_newline?(&1)))
  end

  defp double_spaced_narrative?(text) do
    lines = String.split(text, "\n")

    no_adjacent_non_empty?(text) and non_empty_count(text) >= 2 and
      (quad_newline?(text) or wmo_signal?(text) or headline_signal?(lines))
  end

  defp quad_newline?(text), do: String.contains?(text, "\n\n\n\n")

  defp non_empty_count(text), do: text |> String.split("\n") |> Enum.count(&non_empty?/1)

  defp non_empty?(line), do: String.trim(line) != ""

  defp no_adjacent_non_empty?(text) do
    text
    |> String.split("\n")
    |> Enum.chunk_every(2, 1, :discard)
    |> Enum.all?(fn [a, b] -> not (non_empty?(a) and non_empty?(b)) end)
  end

  defp wmo_signal?(text) do
    text
    |> String.split("\n")
    |> Enum.map(&strip/1)
    |> Enum.chunk_every(3, 1, :discard)
    |> Enum.any?(fn [a, blank, b] -> blank == "" and (header_then_awips?(a, b) or preamble_then_header?(a, b)) end)
  end

  defp header_then_awips?(a, b), do: header?(a) and Regex.match?(~r/^[A-Z0-9]{4,6}$/, b)
  defp preamble_then_header?(a, b), do: Regex.match?(~r/^\d{3}$/, a) and header?(b)

  defp header?(line), do: match?({:ok, _}, WMO.parse_header(line))

  defp strip(line), do: line |> String.replace(~r/[[:cntrl:]]/, "") |> String.trim()

  defp headline_signal?(lines) do
    lines
    |> Enum.chunk_every(3, 1, :discard)
    |> Enum.any?(fn [a, blank, b] -> String.trim(blank) == "" and unclosed_headline?(a) and non_empty?(b) end)
  end

  defp unclosed_headline?(line) do
    line = String.trim(line)

    String.starts_with?(line, "...") and not Regex.match?(~r/^\.+$/, line) and not String.ends_with?(line, "...")
  end
end
