defmodule GatorWeb.PageController do
  use GatorWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
