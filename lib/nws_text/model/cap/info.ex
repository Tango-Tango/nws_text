defmodule NwsText.Model.CAP.Info do
  @moduledoc "CAP info entry."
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
