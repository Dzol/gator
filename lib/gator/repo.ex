defmodule Gator.Repo do
  use Ecto.Repo,
    otp_app: :gator,
    adapter: Ecto.Adapters.Postgres
end
