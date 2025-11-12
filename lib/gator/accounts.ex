defmodule Gator.Accounts do
  use Ash.Domain,
    otp_app: :gator

  resources do
    resource Gator.Accounts.Token
    resource Gator.Accounts.User
  end
end
