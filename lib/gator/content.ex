defmodule Gator.Content do
  use Ash.Domain,
    otp_app: :gator

  resources do
    resource Gator.Content.Story
  end
end
