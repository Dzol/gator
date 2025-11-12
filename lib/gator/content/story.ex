defmodule Gator.Content.Story do
  use Ash.Resource, otp_app: :gator, domain: Gator.Content, data_layer: AshPostgres.DataLayer

  postgres do
    table "stories"
    repo Gator.Repo
  end

  actions do
    create :submit do
      accept [:title, :blurb, :link]
    end

    read :open do
      # e.g. load comment thread, etc.
    end

    read :list do
      # e.g. sort by score, etc.
    end
  end

  attributes do
    uuid_primary_key :id

    attribute :title, :string
    attribute :blurb, :string
    attribute :link, :string

    create_timestamp :inserted_at
    update_timestamp :updated_at
  end
end
