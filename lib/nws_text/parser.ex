defmodule NwsText.Parser do
  @moduledoc false
  alias NwsText.Model.TextProduct
  alias NwsText.ParseError
  alias NwsText.Parser.{CAP, LineEndings, Segments, WMO}

  def parse(raw, reference) do
    normalized = LineEndings.normalize_product(raw)

    with {:ok, header} <- parse_header(normalized, reference),
         {cap, cap_diagnostics} = CAP.parse(normalized.raw_xml, raw),
         {:ok, segments, diagnostics} <- parse_segments(normalized, header, raw) do
      {:ok,
       struct(
         TextProduct,
         Map.merge(header, %{
           raw_text: raw,
           reference_time: reference,
           cap: cap,
           segments: segments,
           diagnostics: cap_diagnostics ++ diagnostics
         })
       )}
    end
  end

  defp parse_header(normalized, reference) do
    case WMO.parse(normalized.working_text, reference) do
      {:error, %ParseError{} = error} -> {:error, map_error(error, normalized)}
      other -> other
    end
  end

  defp parse_segments(normalized, header, raw) do
    result =
      Segments.parse(
        normalized.working_text,
        header.wmo_issued_at,
        normalized.raw_xml,
        header.issuing_center,
        raw,
        normalized.line_spans
      )

    case result do
      {:error, %ParseError{} = error} ->
        {:error, map_error(error, normalized)}

      {:ok, segments, diagnostics} ->
        {:ok, segments, Enum.map(diagnostics, &%{&1 | line: map_line(&1.line, normalized)})}
    end
  end

  defp map_error(%ParseError{line: line} = error, normalized), do: %{error | line: map_line(line, normalized)}

  defp map_line(line, normalized) when is_integer(line), do: Map.get(normalized.line_map, line, line)
  defp map_line(line, _), do: line
end
