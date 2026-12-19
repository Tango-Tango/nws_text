defmodule NwsText.Parser.CAP do
  @moduledoc false
  alias NwsText.Diagnostic
  alias NwsText.Model.CAP
  alias NwsText.Model.CAP.{Area, Info}
  alias NwsText.Parser.CAP.Boundary

  @max_xml_bytes 1_000_000
  @namespace "urn:oasis:names:tc:emergency:cap:1.2"

  defdelegate extract(text), to: Boundary

  def parse(nil, _text), do: {nil, []}

  def parse(xml, text) do
    line =
      case :binary.match(text, xml) do
        {offset, _} -> text |> binary_part(0, offset) |> String.split("\n") |> length()
        :nomatch -> 1
      end

    {cap, diagnostics} =
      cond do
        byte_size(xml) > @max_xml_bytes -> diagnostic(:cap_too_large)
        Regex.match?(~r/<!\s*(?:DOCTYPE|ENTITY)\b/i, text) -> diagnostic(:cap_unsafe_xml)
        true -> decode(xml)
      end

    {cap, Enum.map(diagnostics, fn %Diagnostic{} = note -> %{note | line: line} end)}
  end

  defp decode(xml) do
    with {:ok, {name, attrs, _} = root} <- Saxy.SimpleForm.parse_string(xml, expand_entity: :skip),
         scope = namespace_scope(%{}, attrs),
         true <- cap_element?(name, "alert", scope) do
      build(root, scope)
    else
      _ -> diagnostic(:invalid_cap)
    end
  end

  defp build(root, scope) do
    case timestamp(value(root, "sent", scope)) do
      {:ok, sent_at} ->
        {infos, diagnostics} = collect(children(root, "info", scope), &info/2)

        {%CAP{
           identifier: value(root, "identifier", scope),
           sender: value(root, "sender", scope),
           sent_at: sent_at,
           status: value(root, "status", scope),
           message_type: value(root, "msgType", scope),
           source: value(root, "source", scope),
           scope: value(root, "scope", scope),
           note: value(root, "note", scope),
           codes: values(root, "code", scope),
           references: String.split(value(root, "references", scope) || ""),
           infos: infos
         }, diagnostics}

      :error ->
        diagnostic(:invalid_cap_timestamp, "invalid CAP sent timestamp")
    end
  end

  defp timestamp(nil), do: :error

  defp timestamp(text) do
    normalized = String.replace_suffix(text, "-00:00", "+00:00")

    case DateTime.from_iso8601(normalized) do
      {:ok, datetime, _} -> {:ok, datetime}
      _ -> :error
    end
  end

  defp optional_timestamp(node, tag, scope) do
    case value(node, tag, scope) do
      nil ->
        {nil, []}

      text ->
        case timestamp(text) do
          {:ok, datetime} -> {datetime, []}
          :error -> {nil, [note(:invalid_cap_timestamp, "invalid CAP #{tag} timestamp")]}
        end
    end
  end

  defp collect(nodes, fun) do
    {items, diagnostics} = nodes |> Enum.map(fn {node, scope} -> fun.(node, scope) end) |> Enum.unzip()
    {items, List.flatten(diagnostics)}
  end

  defp info(node, scope) do
    {effective_at, d1} = optional_timestamp(node, "effective", scope)
    {onset_at, d2} = optional_timestamp(node, "onset", scope)
    {expires_at, d3} = optional_timestamp(node, "expires", scope)
    {areas, d4} = collect(children(node, "area", scope), &area/2)

    {%Info{
       language: value(node, "language", scope),
       category: value(node, "category", scope),
       event: value(node, "event", scope),
       response_type: value(node, "responseType", scope),
       urgency: value(node, "urgency", scope),
       severity: value(node, "severity", scope),
       certainty: value(node, "certainty", scope),
       effective_at: effective_at,
       onset_at: onset_at,
       expires_at: expires_at,
       sender_name: value(node, "senderName", scope),
       headline: value(node, "headline", scope),
       description: value(node, "description", scope),
       instruction: value(node, "instruction", scope),
       web: value(node, "web", scope),
       event_codes: codes(node, "eventCode", scope),
       parameters: codes(node, "parameter", scope),
       areas: areas
     }, d1 ++ d2 ++ d3 ++ d4}
  end

  defp area(node, scope) do
    results = node |> children("polygon", scope) |> Enum.map(fn {child, _scope} -> polygon(child) end)

    {%Area{
       description: value(node, "areaDesc", scope),
       geocodes: codes(node, "geocode", scope),
       polygons: for({:ok, polygon} <- results, do: polygon)
     }, for({:error, diagnostic} <- results, do: diagnostic)}
  end

  defp polygon({_, _, content} = node) do
    with true <- Enum.all?(content, &is_binary/1),
         text = text(node),
         {:ok, points} <- points(text),
         true <- length(Enum.uniq(points)) >= 3 do
      ring = if hd(points) == List.last(points), do: points, else: points ++ [hd(points)]
      {:ok, %Geo.Polygon{coordinates: [ring], srid: 4326}}
    else
      _ -> {:error, note(:invalid_cap_polygon, "invalid CAP polygon")}
    end
  end

  defp points(text) do
    text
    |> String.split()
    |> Enum.reduce_while({:ok, []}, fn pair, {:ok, acc} ->
      case point(pair) do
        {:ok, point} -> {:cont, {:ok, [point | acc]}}
        :error -> {:halt, :error}
      end
    end)
    |> case do
      {:ok, []} -> :error
      {:ok, acc} -> {:ok, Enum.reverse(acc)}
      :error -> :error
    end
  end

  defp point(pair) do
    with [lat_text, lon_text] <- String.split(pair, ","),
         {:ok, lat} <- float(lat_text),
         {:ok, lon} <- float(lon_text),
         true <- lat >= -90 and lat <= 90 and lon >= -180 and lon <= 180 do
      {:ok, {lon, lat}}
    else
      _ -> :error
    end
  end

  defp float(text) do
    case Float.parse(text) do
      {number, ""} -> {:ok, number + 0.0}
      _ -> :error
    end
  end

  defp codes(node, tag, scope),
    do: Enum.map(children(node, tag, scope), fn {child, child_scope} -> code(child, child_scope) end)

  defp values(node, tag, scope), do: node |> children(tag, scope) |> Enum.map(fn {child, _} -> text(child) end)

  defp text({_, _, content}), do: content |> Enum.filter(&is_binary/1) |> Enum.join() |> String.trim()

  defp note(code, message), do: %Diagnostic{code: code, line: nil, message: message}

  defp code(node, scope), do: %{name: value(node, "valueName", scope), value: value(node, "value", scope)}

  defp value(node, tag, scope) do
    case children(node, tag, scope) do
      [{node, _} | _] ->
        text(node)

      _ ->
        nil
    end
  end

  defp children({_, _, content}, tag, scope) do
    Enum.flat_map(content, fn
      {name, attrs, _} = node ->
        child_scope = namespace_scope(scope, attrs)
        if cap_element?(name, tag, child_scope), do: [{node, child_scope}], else: []

      _ ->
        []
    end)
  end

  defp namespace_scope(scope, attrs) do
    Enum.reduce(attrs, scope, fn
      {"xmlns", uri}, scope -> Map.put(scope, "", uri)
      {"xmlns:" <> prefix, uri}, scope -> Map.put(scope, prefix, uri)
      _, scope -> scope
    end)
  end

  defp cap_element?(name, tag, scope) do
    case String.split(name, ":", parts: 2) do
      [^tag] -> Map.get(scope, "") == @namespace
      [prefix, ^tag] -> Map.get(scope, prefix) == @namespace
      _ -> false
    end
  end

  defp diagnostic(code), do: diagnostic(code, Atom.to_string(code))
  defp diagnostic(code, message), do: {nil, [note(code, message)]}
end
