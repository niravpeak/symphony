defmodule SymphonyElixirWeb.TodoLive do
  @moduledoc """
  Browser-backed todo application served from the root route.
  """

  use Phoenix.LiveView, layout: {SymphonyElixirWeb.Layouts, :app}

  @impl true
  def mount(_params, _session, socket) do
    {:ok, assign(socket, :page_title, "Todo")}
  end

  @impl true
  def render(assigns) do
    assigns = assign(assigns, :favicon_url, SymphonyElixirWeb.StaticAssets.favicon_url())

    ~H"""
    <section id="todo-app" class="todo-shell" data-todo-app phx-hook="TodoApp" phx-update="ignore">
      <header class="todo-header">
        <div class="todo-brand">
          <img class="todo-mark" src={@favicon_url} width="56" height="56" alt="" />
          <div>
            <p class="todo-kicker">Todo</p>
            <h1 class="todo-title">Today</h1>
          </div>
        </div>
        <p class="todo-date" data-todo-date></p>
      </header>

      <section class="todo-panel" aria-label="Create todo">
        <form class="todo-form" data-todo-form>
          <label class="visually-hidden" for="todo-input">Task</label>
          <input
            id="todo-input"
            class="todo-input"
            data-todo-input
            type="text"
            autocomplete="off"
            maxlength="140"
            placeholder="Add a task"
          />
          <button class="todo-add-button" type="submit" aria-label="Add todo">
            <span aria-hidden="true">+</span>
          </button>
        </form>
        <p class="todo-error" data-todo-error role="alert" hidden>Enter a task before adding it.</p>
      </section>

      <section class="todo-panel todo-panel-main" aria-label="Todo list">
        <div class="todo-toolbar">
          <div class="todo-filters" role="group" aria-label="Todo filters">
            <button class="todo-filter is-active" type="button" data-todo-filter="all" aria-pressed="true">
              All <span class="todo-count" data-todo-count="all">0</span>
            </button>
            <button class="todo-filter" type="button" data-todo-filter="active" aria-pressed="false">
              Active <span class="todo-count" data-todo-count="active">0</span>
            </button>
            <button class="todo-filter" type="button" data-todo-filter="completed" aria-pressed="false">
              Done <span class="todo-count" data-todo-count="completed">0</span>
            </button>
          </div>

          <button class="todo-clear" type="button" data-todo-clear disabled>Clear completed</button>
        </div>

        <ul class="todo-list" data-todo-list aria-live="polite"></ul>
        <p class="todo-empty" data-todo-empty>No tasks yet.</p>
      </section>
    </section>
    """
  end
end
