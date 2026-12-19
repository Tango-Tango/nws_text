defmodule NwsText.Model.Segment do
  @moduledoc """
  An ordered portion of a text product; raw text is retained unchanged.

  Non-empty text after the final `$$` (such as forecaster initials or signatures
  like `WR`) is preserved as a trailing segment with empty `ugc_codes` and
  `vtec_codes`, for raw-text fidelity. Callers that only want coded segments
  should filter accordingly.
  """
  defstruct [
    :index,
    :raw_text,
    :ugc_expires_at,
    :polygon,
    ugc_codes: [],
    vtec_codes: [],
    hydrologic_vtec: [],
    motions: [],
    headlines: [],
    impact_tags: []
  ]
end
