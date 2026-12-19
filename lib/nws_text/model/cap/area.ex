defmodule NwsText.Model.CAP.Area do
  @moduledoc """
  CAP area.

  `description` is the area description. `geocodes` is a list of
  `%{name: String.t() | nil, value: String.t() | nil}` maps. `polygons` is a
  list of closed `%Geo.Polygon{srid: 4326}` structs with `{lon, lat}`
  coordinates, converted from CAP's `lat,lon` order; invalid polygons are omitted.
  """
  defstruct [:description, geocodes: [], polygons: []]
end
