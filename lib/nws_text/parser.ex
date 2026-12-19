defmodule NwsText.Parser do
  @moduledoc false
  alias NwsText.Model.TextProduct
  alias NwsText.Parser.{CAP, LineEndings, Segments, WMO}

  def parse(raw, reference) do
    {working_text, xml} = LineEndings.normalize_product(raw)

    with {:ok, header} <- WMO.parse(working_text, reference),
         {cap, cap_diagnostics} = CAP.parse(xml, working_text),
         {:ok, segments, diagnostics} <- Segments.parse(working_text, header.wmo_issued_at, xml, header.issuing_center) do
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
end
