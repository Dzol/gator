defmodule GatorWeb.StoryLive.Index do
  use GatorWeb, :live_view

  on_mount {GatorWeb.LiveUserAuth, :live_user_optional}

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} current_user={@current_user}>
      <.header>
        <div class="flex flex-row space-x-4 items-center">
          <div class="text-3xl">🐊</div>
          <div>Welcome; Gator Is A Link Aggregator</div>
        </div>
        <:actions>
          <.button variant="primary" navigate={~p"/stories/new"}>
            <.icon name="hero-plus" /> New Story
          </.button>
        </:actions>
      </.header>

      <ul id="story-list" phx-update="stream" class="list bg-base-100">
        <%= for {id, story} <- @streams.stories do %>
          <li id={id} class="list-row">
            <div hidden></div>

            <div>
              <div>
                <span>{story.title}</span> <span class="text-xs">via {story.contributor.email}</span>
              </div>
              <div class="text-xs text-blue-600 hover:text-blue-800 hover:underline hover:cursor-pointer">
                {story.link}
              </div>
            </div>

            <p class="list-col-wrap text-xs">
              {story.blurb}
            </p>

            <div class="sr-only">
              <.link navigate={~p"/stories/#{story}"}>Show</.link>
            </div>

            <.link navigate={~p"/stories/#{story}/edit"}>
              <.icon name="hero-pencil-square" />
            </.link>

            <.link
              phx-click={JS.push("delete", value: %{id: story.id}) |> hide("##{id}")}
              data-confirm="Are you sure?"
            >
              <.icon name="hero-trash" />
            </.link>
          </li>
        <% end %>
      </ul>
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
