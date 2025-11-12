defmodule Gator.Secrets do
  use AshAuthentication.Secret

  def secret_for(
        [:authentication, :tokens, :signing_secret],
        Gator.Accounts.User,
        _opts,
        _context
      ) do
    Application.fetch_env(:gator, :token_signing_secret)
  end
end
