defmodule GatorWeb.PageHTML do
  @moduledoc """
  This module contains pages rendered by PageController.

  See the `page_html` directory for all templates available.
  """
  use GatorWeb, :html

  embed_templates "page_html/*"
end
