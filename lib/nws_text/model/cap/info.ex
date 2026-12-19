defmodule NwsText.Model.CAP.Info do
  @moduledoc """
  CAP info entry.

  Text fields are strings or `nil` when absent. `effective_at`, `onset_at` and
  `expires_at` are UTC `DateTime`s, or `nil` when absent or invalid.

  `event_codes` and `parameters` are lists of
  `%{name: String.t() | nil, value: String.t() | nil}` maps in document order.
  `areas` is a list of `NwsText.Model.CAP.Area`.
  """
  defstruct [
    :event,
    :language,
    :category,
    :response_type,
    :urgency,
    :severity,
    :certainty,
    :effective_at,
    :onset_at,
    :expires_at,
    :sender_name,
    :headline,
    :description,
    :instruction,
    :web,
    event_codes: [],
    parameters: [],
    areas: []
  ]
end
