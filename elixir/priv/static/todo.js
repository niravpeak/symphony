(function () {
  var STORAGE_KEY = "symphony.todo.items.v1";
  var FILTER_KEY = "symphony.todo.filter.v1";

  function loadTodos() {
    try {
      var parsed = JSON.parse(window.localStorage.getItem(STORAGE_KEY) || "[]");
      return Array.isArray(parsed) ? parsed : [];
    } catch (_error) {
      return [];
    }
  }

  function saveTodos(todos) {
    window.localStorage.setItem(STORAGE_KEY, JSON.stringify(todos));
  }

  function loadFilter() {
    var filter = window.localStorage.getItem(FILTER_KEY);
    return ["all", "active", "completed"].indexOf(filter) >= 0 ? filter : "all";
  }

  function saveFilter(filter) {
    window.localStorage.setItem(FILTER_KEY, filter);
  }

  function countsFor(todos) {
    var completed = todos.filter(function (todo) {
      return todo.completed;
    }).length;

    return {
      all: todos.length,
      completed: completed,
      active: todos.length - completed
    };
  }

  function filteredTodos(todos, filter) {
    if (filter === "active") {
      return todos.filter(function (todo) {
        return !todo.completed;
      });
    }

    if (filter === "completed") {
      return todos.filter(function (todo) {
        return todo.completed;
      });
    }

    return todos;
  }

  function makeId() {
    return Date.now().toString(36) + Math.random().toString(36).slice(2, 8);
  }

  function setError(root, visible) {
    var input = root.querySelector("[data-todo-input]");
    var error = root.querySelector("[data-todo-error]");

    if (!input || !error) return;

    input.setAttribute("aria-invalid", visible ? "true" : "false");
    error.hidden = !visible;
  }

  function createTodoRow(todo, onToggle, onDelete) {
    var item = document.createElement("li");
    item.className = "todo-item";
    if (todo.completed) item.classList.add("is-completed");

    var label = document.createElement("label");
    label.className = "todo-check";

    var checkbox = document.createElement("input");
    checkbox.type = "checkbox";
    checkbox.checked = todo.completed;
    checkbox.setAttribute("aria-label", "Mark " + todo.title + " complete");
    checkbox.addEventListener("change", function () {
      onToggle(todo.id);
    });

    var box = document.createElement("span");
    box.className = "todo-box";
    box.setAttribute("aria-hidden", "true");

    var title = document.createElement("span");
    title.className = "todo-text";
    title.textContent = todo.title;

    label.appendChild(checkbox);
    label.appendChild(box);
    label.appendChild(title);

    var removeButton = document.createElement("button");
    removeButton.className = "todo-delete";
    removeButton.type = "button";
    removeButton.setAttribute("aria-label", "Delete " + todo.title);
    removeButton.textContent = "x";
    removeButton.addEventListener("click", function () {
      onDelete(todo.id);
    });

    item.appendChild(label);
    item.appendChild(removeButton);

    return item;
  }

  function boot(root) {
    if (!root || root.__todoReady) return;
    root.__todoReady = true;

    var form = root.querySelector("[data-todo-form]");
    var input = root.querySelector("[data-todo-input]");
    var list = root.querySelector("[data-todo-list]");
    var empty = root.querySelector("[data-todo-empty]");
    var clear = root.querySelector("[data-todo-clear]");
    var date = root.querySelector("[data-todo-date]");
    var filters = Array.prototype.slice.call(root.querySelectorAll("[data-todo-filter]"));
    var countNodes = Array.prototype.slice.call(root.querySelectorAll("[data-todo-count]"));
    var todos = loadTodos();
    var currentFilter = loadFilter();

    if (date) {
      date.textContent = new Intl.DateTimeFormat(undefined, {
        weekday: "long",
        month: "short",
        day: "numeric"
      }).format(new Date());
    }

    function persistAndRender() {
      saveTodos(todos);
      render();
    }

    function toggleTodo(id) {
      todos = todos.map(function (todo) {
        return todo.id === id ? Object.assign({}, todo, {completed: !todo.completed}) : todo;
      });
      persistAndRender();
    }

    function deleteTodo(id) {
      todos = todos.filter(function (todo) {
        return todo.id !== id;
      });
      persistAndRender();
    }

    function render() {
      var counts = countsFor(todos);
      var visibleTodos = filteredTodos(todos, currentFilter);

      filters.forEach(function (button) {
        var active = button.getAttribute("data-todo-filter") === currentFilter;
        button.classList.toggle("is-active", active);
        button.setAttribute("aria-pressed", active ? "true" : "false");
      });

      countNodes.forEach(function (node) {
        var key = node.getAttribute("data-todo-count");
        node.textContent = String(counts[key] || 0);
      });

      if (clear) clear.disabled = counts.completed === 0;

      list.replaceChildren();
      visibleTodos.forEach(function (todo) {
        list.appendChild(createTodoRow(todo, toggleTodo, deleteTodo));
      });

      empty.hidden = visibleTodos.length !== 0;
      if (visibleTodos.length === 0) {
        empty.textContent =
          todos.length === 0
            ? "No tasks yet."
            : currentFilter === "active"
              ? "No active tasks."
              : "No completed tasks.";
      }
    }

    form.addEventListener("submit", function (event) {
      event.preventDefault();

      var title = input.value.trim().replace(/\s+/g, " ");
      if (!title) {
        setError(root, true);
        input.focus();
        return;
      }

      setError(root, false);
      todos = [{id: makeId(), title: title, completed: false}].concat(todos);
      input.value = "";
      currentFilter = "all";
      saveFilter(currentFilter);
      persistAndRender();
    });

    input.addEventListener("input", function () {
      if (input.value.trim()) setError(root, false);
    });

    filters.forEach(function (button) {
      button.addEventListener("click", function () {
        currentFilter = button.getAttribute("data-todo-filter");
        saveFilter(currentFilter);
        render();
      });
    });

    clear.addEventListener("click", function () {
      todos = todos.filter(function (todo) {
        return !todo.completed;
      });
      persistAndRender();
    });

    render();
  }

  window.SymphonyTodoHooks = {
    TodoApp: {
      mounted: function () {
        boot(this.el);
      },
      updated: function () {
        boot(this.el);
      }
    }
  };

  window.addEventListener("DOMContentLoaded", function () {
    document.querySelectorAll("[data-todo-app]").forEach(boot);
  });
})();
