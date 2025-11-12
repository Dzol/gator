defmodule GatorWeb.StoryLive.Show do
  use GatorWeb, :live_view

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash}>
      <.header>
        Story {@story.id}
        <:subtitle>This is a story record from your database.</:subtitle>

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
        <:item title="Id">{@story.id}</:item>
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
