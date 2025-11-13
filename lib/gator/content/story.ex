defmodule Gator.Content.Story do
  use Ash.Resource, otp_app: :gator, domain: Gator.Content, data_layer: AshPostgres.DataLayer

  postgres do
    table "stories"
    repo Gator.Repo
  end

  actions do
    create :submit do
      primary? true
      argument :contributor_id, :uuid
      accept [:contributor_id, :title, :blurb, :link]
      change manage_relationship(:contributor_id, :contributor, type: :append)
    end

    read :open do
      # e.g. load comment thread, etc.
    end

    read :board do
      # This is the primary read action because it will be the most
      # used
      primary? true
      # e.g. sort by score, etc.
      prepare build(load: [contributor: [:email]])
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

  relationships do
    belongs_to :contributor, Gator.Accounts.User
  end
end
