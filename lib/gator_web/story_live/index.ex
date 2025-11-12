defmodule GatorWeb.StoryLive.Index do
  use GatorWeb, :live_view

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash}>
      <.header>
        <div class="flex flex-row space-x-4">
          <div class="text-3xl">🐊</div>
          <div>Listing Stories</div>
        </div>
        <:actions>
          <.button variant="primary" navigate={~p"/stories/new"}>
            <.icon name="hero-plus" /> New Story
          </.button>
        </:actions>
      </.header>

      <.table
        id="stories"
        rows={@streams.stories}
        row_click={fn {_id, story} -> JS.navigate(~p"/stories/#{story}") end}
      >
        <:col :let={{_id, story}} label="Title">{story.title}</:col>
        <:col :let={{_id, story}} label="Link">{story.link}</:col>

        <:action :let={{_id, story}}>
          <div class="sr-only">
            <.link navigate={~p"/stories/#{story}"}>Show</.link>
          </div>

          <.link navigate={~p"/stories/#{story}/edit"}>Edit</.link>
        </:action>

        <:action :let={{id, story}}>
          <.link
            phx-click={JS.push("delete", value: %{id: story.id}) |> hide("##{id}")}
            data-confirm="Are you sure?"
          >
            Delete
          </.link>
        </:action>
      </.table>
    </Layouts.app>
    """
  end

  @impl true
  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign(:page_title, "Listing Stories")
     |> stream(:stories, Ash.read!(Gator.Content.Story))}
  end

  @impl true
  def handle_event("delete", %{"id" => id}, socket) do
    story = Ash.get!(Gator.Content.Story, id)
    Ash.destroy!(story)

    {:noreply, stream_delete(socket, :stories, story)}
  end
end
