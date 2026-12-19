defmodule NwsText.Model.CAP do
  @moduledoc """
  CAP 1.2 envelope.

  Fields: `identifier`, `sender`, `sent_at`, `status`, `message_type`, `source`,
  `scope`, `note`, `codes` (list of strings), `references` (list of strings) and
  `infos` (list of `NwsText.Model.CAP.Info`).

  `sent_at` is a UTC `DateTime`. Absent optional text elements are `nil`; empty
  ones are `""`.
  """
  defstruct [
    :identifier,
    :sender,
    :sent_at,
    :status,
    :message_type,
    :source,
    :scope,
    :note,
    codes: [],
    references: [],
    infos: []
  ]
end
