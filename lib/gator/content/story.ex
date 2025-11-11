defmodule Gator.Content.Story do
  use Ash.Resource, otp_app: :gator, domain: Gator.Content, data_layer: AshPostgres.DataLayer

  postgres do
    table "stories"
    repo Gator.Repo
  end
end
