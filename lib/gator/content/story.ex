defmodule Gator.Content.Story do
  use Ash.Resource, otp_app: :gator, domain: Gator.Content, data_layer: AshPostgres.DataLayer

  postgres do
    table "stories"
    repo Gator.Repo
  end

  actions do
    create :submit do
      primary? true
      accept [:title, :blurb, :link]
    end

    read :open do
      # e.g. load comment thread, etc.
    end

    read :list do
      # This is the primary read action because it will be the most
      # used
      primary? true
      # e.g. sort by score, etc.
    end

    update :fix do
      primary? true
      accept [:title, :blurb, :link]
    end

    destroy :retract do
      primary? true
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
