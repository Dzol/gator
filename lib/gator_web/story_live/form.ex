defmodule GatorWeb.StoryLive.Form do
  use GatorWeb, :live_view

  on_mount {GatorWeb.LiveUserAuth, :live_user_required}

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} current_user={@current_user}>
      <.header>
        {@page_title}
        <:subtitle>Use this form to manage story records in your database.</:subtitle>
      </.header>

      <.form for={@form} id="story-form" phx-change="validate" phx-submit="save">
        <.input field={@form[:title]} type="text" label="Title" />
        <.input field={@form[:blurb]} type="textarea" label="Blurb" />
        <.input field={@form[:link]} type="url" label="Link" />

        <.button phx-disable-with="Saving..." variant="primary">Save Story</.button>
        <.button navigate={return_path(@return_to, @story)}>Cancel</.button>
      </.form>
    </Layouts.app>
    """
  end

  @impl true
  def mount(params, _session, socket) do
    story =
      case params["id"] do
        nil -> nil
        id -> Ash.get!(Gator.Content.Story, id)
      end

    action = if is_nil(story), do: "New", else: "Edit"
    page_title = action <> " " <> "Story"

    {:ok,
     socket
     |> assign(:return_to, return_to(params["return_to"]))
     |> assign(story: story)
     |> assign(:page_title, page_title)
     |> assign_form()}
  end

  defp return_to("show"), do: "show"
  defp return_to(_), do: "index"

  @impl true
  def handle_event("validate", %{"story" => story_params}, socket) do
    {:noreply, assign(socket, form: AshPhoenix.Form.validate(socket.assigns.form, story_params))}
  end

  def handle_event("save", %{"story" => story_params}, socket) do
    story_params = Map.put_new(story_params, "contributor_id", socket.assigns.current_user.id)

    case AshPhoenix.Form.submit(socket.assigns.form, params: story_params) do
      {:ok, story} ->
        notify_parent({:saved, story})

        socket =
          socket
          |> put_flash(:info, "Story #{socket.assigns.form.source.type}d successfully")
          |> push_navigate(to: return_path(socket.assigns.return_to, story))

        {:noreply, socket}

      {:error, form} ->
        {:noreply, assign(socket, form: form)}
    end
  end

  defp notify_parent(msg), do: send(self(), {__MODULE__, msg})

  defp assign_form(%{assigns: %{story: story}} = socket) do
    form =
      if story do
        AshPhoenix.Form.for_update(story, :fix, as: "story")
      else
        opts = [as: "story", actor: socket.assigns.current_user]
        AshPhoenix.Form.for_create(Gator.Content.Story, :submit, opts)
      end

    assign(socket, form: to_form(form))
  end

  defp return_path("index", _story), do: ~p"/stories"
  defp return_path("show", story), do: ~p"/stories/#{story.id}"
end
