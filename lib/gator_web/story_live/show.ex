defmodule GatorWeb.StoryLive.Show do
  use GatorWeb, :live_view

  on_mount {GatorWeb.LiveUserAuth, :live_user_optional}

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash}>
      <.header>
        {@story.title}
        <:subtitle>{@story.link}</:subtitle>

        <:actions>
          <.button navigate={~p"/stories"}>
            <.icon name="hero-arrow-left" />
          </.button>
          <.button variant="primary" navigate={~p"/stories/#{@story}/edit?return_to=show"}>
            <.icon name="hero-pencil-square" /> Edit Story
          </.button>
        </:actions>
      </.header>

      <.list>
        <:item title="Blurb">{@story.blurb}</:item>
      </.list>
    </Layouts.app>
    """
  end

  @impl true
  def mount(%{"id" => id}, _session, socket) do
    {:ok,
     socket
     |> assign(:page_title, "Show Story")
     |> assign(:story, Ash.get!(Gator.Content.Story, id))}
  end
end
