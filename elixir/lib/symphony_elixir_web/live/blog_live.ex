defmodule SymphonyElixirWeb.BlogLive do
  @moduledoc """
  Blogger website experience served from the Symphony web endpoint.
  """

  use Phoenix.LiveView, layout: {SymphonyElixirWeb.Layouts, :app}

  alias SymphonyElixirWeb.StaticAssets

  @filters ["All", "Essays", "Travel", "Design", "Food", "Field Notes"]

  @posts [
    %{
      slug: "quiet-systems-noisy-morning",
      title: "Quiet Systems for a Noisy Morning",
      dek: "A practical essay on shaping the first hour of the day around fewer choices and better signals.",
      category: "Essays",
      tags: ["Rituals", "Focus", "Writing"],
      author: "Mara Vale",
      date: "Jun 19, 2026",
      read_time: "7 min read",
      featured: true,
      sections: [
        %{
          heading: "The first signal wins",
          paragraphs: [
            "A good morning routine is less about discipline than friction. The notebook is already open, the phone is across the room, and the first tab is the draft that mattered yesterday.",
            "That small arrangement keeps the day from becoming a referendum on attention. It gives the next choice a physical shape before the inbox can invent a louder one."
          ]
        },
        %{
          heading: "Make the system visible",
          paragraphs: [
            "I keep three visible queues: one page for notes, one tray for mail, and one calendar block for deep work. Anything that cannot fit those queues waits outside the room.",
            "The point is not a perfect process. The point is a calm place to notice when the process is starting to leak."
          ]
        }
      ]
    },
    %{
      slug: "lisbon-after-rain",
      title: "Lisbon After the Rain",
      dek: "Tile, tramlines, late coffee, and the narrow streets that become mirrors after a June storm.",
      category: "Travel",
      tags: ["Cities", "Walking", "Field Notes"],
      author: "Ilya Chen",
      date: "Jun 15, 2026",
      read_time: "5 min read",
      featured: false,
      sections: [
        %{
          heading: "A city in reflections",
          paragraphs: [
            "After the rain, Lisbon becomes a second city stacked under the first. Blue tiles, yellow trams, and balcony plants all return from the pavement in softened color.",
            "The best route is the one that refuses efficiency: down to the river, back through the side street, up a hill you did not mean to climb."
          ]
        },
        %{
          heading: "Lunch without a plan",
          paragraphs: [
            "I found a counter with six seats and a paper menu that changed whenever the cook crossed something out. The meal was grilled sardines, potatoes, and an orange still cold from the market.",
            "Travel writing often hunts for revelation, but the better note is smaller: a city can be generous without announcing it."
          ]
        }
      ]
    },
    %{
      slug: "studio-desk-audit",
      title: "The Studio Desk Audit",
      dek: "A three-zone desk reset for people who draft, research, edit, and still want room for coffee.",
      category: "Design",
      tags: ["Workspace", "Tools", "Writing"],
      author: "Nora Saye",
      date: "Jun 11, 2026",
      read_time: "6 min read",
      featured: false,
      sections: [
        %{
          heading: "Three zones, one surface",
          paragraphs: [
            "A desk works harder when each zone has one job. The left edge catches raw inputs, the center keeps the active draft, and the right edge holds tools that should not become decisions.",
            "The test is simple: can you return to the page after standing up for five minutes? If the answer is no, the desk is asking you to solve too much."
          ]
        },
        %{
          heading: "Remove one beautiful obstacle",
          paragraphs: [
            "The most useful change was removing the object I liked looking at but never used. It had become a polite interruption with a walnut base.",
            "Good workspace design is not minimalism. It is honesty about what earns a place within reach."
          ]
        }
      ]
    },
    %{
      slug: "market-supper-for-two",
      title: "Market Supper for Two",
      dek: "A loose menu built from herbs, bread, beans, and the best tomatoes on the table.",
      category: "Food",
      tags: ["Cooking", "Markets", "Hosting"],
      author: "Mara Vale",
      date: "Jun 8, 2026",
      read_time: "4 min read",
      featured: false,
      sections: [
        %{
          heading: "Start with the tomatoes",
          paragraphs: [
            "The menu began with tomatoes that smelled like vines and dust. Everything else became a supporting argument: white beans, torn basil, olive oil, and bread warmed directly on the rack.",
            "A market supper is permission to stop optimizing and start arranging what is already good."
          ]
        },
        %{
          heading: "Leave the table unfinished",
          paragraphs: [
            "The best part of a small dinner is the table after everyone has stopped performing. Knives rest across plates, herbs scatter into the salt, and the last heel of bread waits for someone honest.",
            "That is the photograph worth keeping, even if you never take it."
          ]
        }
      ]
    },
    %{
      slug: "notes-on-slow-reporting",
      title: "Notes on Slow Reporting",
      dek: "Field methods for listening longer, taking cleaner notes, and letting a story find its real center.",
      category: "Field Notes",
      tags: ["Reporting", "Interviews", "Craft"],
      author: "Ilya Chen",
      date: "Jun 3, 2026",
      read_time: "8 min read",
      featured: false,
      sections: [
        %{
          heading: "Ask the second question",
          paragraphs: [
            "The first answer is usually a doorway, not a room. Slow reporting begins when you ask the second question and then tolerate the silence that follows.",
            "People often correct themselves into precision if you give them enough space to hear what they just said."
          ]
        },
        %{
          heading: "Keep the weather",
          paragraphs: [
            "Field notes should preserve weather, distance, and interruption. The facts need context, and context is often hiding in the noise around the quote.",
            "A clean transcript can make a real scene feel synthetic. The notebook should remember the room."
          ]
        }
      ]
    },
    %{
      slug: "small-library-index",
      title: "A Small Library Index",
      dek: "A shelf-by-shelf method for turning favorite books into a working map instead of a private museum.",
      category: "Essays",
      tags: ["Books", "Systems", "Research"],
      author: "Nora Saye",
      date: "May 28, 2026",
      read_time: "5 min read",
      featured: false,
      sections: [
        %{
          heading: "Index what you reach for",
          paragraphs: [
            "The useful library is not the biggest one. It is the one that lets a half-formed question find the shelf it belongs to before the thought cools.",
            "I started with a card for each book I had opened twice in the last year. The neglected volumes could wait for a better argument."
          ]
        },
        %{
          heading: "A map, not a monument",
          paragraphs: [
            "Each card gets three fields: the question that brought me back, the page that answered it, and the next book it points toward.",
            "The index turns reading into conversation. It also makes it easier to admit when a book has become furniture."
          ]
        }
      ]
    }
  ]

  @impl true
  def mount(_params, _session, socket) do
    {:ok,
     assign(socket,
       category: "All",
       filters: @filters,
       hero_image_url: StaticAssets.blog_hero_url(),
       page: :index,
       page_title: "Fieldnote Ledger",
       post: nil,
       posts: @posts,
       search: ""
     )}
  end

  @impl true
  def handle_params(%{"slug" => slug}, _uri, socket) do
    case find_post(slug) do
      nil ->
        {:noreply, push_navigate(socket, to: "/blog")}

      post ->
        {:noreply,
         assign(socket,
           category: "All",
           page: :show,
           page_title: "#{post.title} | Fieldnote Ledger",
           post: post,
           search: ""
         )}
    end
  end

  def handle_params(_params, _uri, socket) do
    {:noreply, assign(socket, page: :index, page_title: "Fieldnote Ledger", post: nil)}
  end

  @impl true
  def handle_event("filter", %{"category" => category}, socket) do
    {:noreply, assign(socket, category: normalize_filter(category))}
  end

  def handle_event("search", %{"query" => query}, socket) do
    {:noreply, assign(socket, search: String.trim(query))}
  end

  @impl true
  def render(%{page: :show} = assigns) do
    ~H"""
    <section class="blog-site">
      <nav class="blog-nav" aria-label="Blog">
        <.link navigate="/blog" class="blog-brand">Fieldnote Ledger</.link>
        <.link navigate="/blog" class="blog-nav-link">All stories</.link>
      </nav>

      <article class="blog-article">
        <.link navigate="/blog" class="blog-back-link">Back to all stories</.link>

        <header class="blog-article-header">
          <div class="blog-meta-row">
            <span><%= @post.category %></span>
            <span><%= @post.date %></span>
            <span><%= @post.read_time %></span>
          </div>
          <h1><%= @post.title %></h1>
          <p><%= @post.dek %></p>
          <div class="blog-author-line">By <%= @post.author %></div>
        </header>

        <div class="blog-article-layout">
          <div class="blog-article-body">
            <section :for={section <- @post.sections} class="blog-article-section">
              <h2><%= section.heading %></h2>
              <p :for={paragraph <- section.paragraphs}><%= paragraph %></p>
            </section>
          </div>

          <aside class="blog-article-aside" aria-label="Story tags">
            <p class="blog-aside-label">Filed under</p>
            <div class="blog-tag-list">
              <span :for={tag <- @post.tags} class="blog-tag"><%= tag %></span>
            </div>
          </aside>
        </div>
      </article>
    </section>
    """
  end

  def render(assigns) do
    ~H"""
    <section class="blog-site">
      <nav class="blog-nav" aria-label="Blog">
        <.link navigate="/blog" class="blog-brand">Fieldnote Ledger</.link>
        <a class="blog-nav-link" href="#latest">Latest</a>
      </nav>

      <header class="blog-hero">
        <img
          class="blog-hero-image"
          src={@hero_image_url}
          width="1600"
          height="900"
          alt="Illustrated writing desk with drafts, coffee, and a laptop"
        />
        <div class="blog-hero-panel">
          <p class="blog-kicker">Independent essays and field notes</p>
          <h1>Fieldnote Ledger</h1>
          <p>
            Dispatches on writing, cities, kitchens, studios, and the quiet systems that hold creative work together.
          </p>
        </div>
      </header>

      <section class="blog-featured" aria-labelledby="featured-story-title">
        <div>
          <p class="blog-section-label">Featured</p>
          <h2 id="featured-story-title"><%= featured_post().title %></h2>
          <p><%= featured_post().dek %></p>
        </div>
        <.link navigate={"/blog/#{featured_post().slug}"} class="blog-read-link">
          Read feature
        </.link>
      </section>

      <section class="blog-controls" aria-label="Story filters">
        <form class="blog-search" role="search" phx-change="search">
          <label for="blog-search-input">Search stories</label>
          <input
            id="blog-search-input"
            type="search"
            name="query"
            value={@search}
            placeholder="Search by topic, city, author"
            autocomplete="off"
          />
        </form>

        <div class="blog-filter-row" role="list" aria-label="Categories">
          <button
            :for={filter <- @filters}
            type="button"
            class={["blog-filter-button", @category == filter && "blog-filter-button-active"]}
            phx-click="filter"
            phx-value-category={filter}
          >
            <%= filter %>
          </button>
        </div>
      </section>

      <section id="latest" class="blog-latest" aria-labelledby="latest-stories-title">
        <div class="blog-section-heading">
          <p class="blog-section-label">Latest</p>
          <h2 id="latest-stories-title">Recently published</h2>
          <p><%= result_summary(visible_posts(@posts, @category, @search)) %></p>
        </div>

        <div class="blog-post-grid">
          <article :for={post <- visible_posts(@posts, @category, @search)} class="blog-post-card">
            <div class="blog-meta-row">
              <span><%= post.category %></span>
              <span><%= post.read_time %></span>
            </div>
            <h3>
              <.link navigate={"/blog/#{post.slug}"}><%= post.title %></.link>
            </h3>
            <p><%= post.dek %></p>
            <div class="blog-card-footer">
              <span><%= post.author %></span>
              <span><%= post.date %></span>
            </div>
            <div class="blog-tag-list">
              <span :for={tag <- post.tags} class="blog-tag"><%= tag %></span>
            </div>
          </article>
        </div>

        <p :if={visible_posts(@posts, @category, @search) == []} class="blog-empty-state">
          No stories match the current query.
        </p>
      </section>
    </section>
    """
  end

  defp featured_post do
    Enum.find(@posts, & &1.featured)
  end

  defp find_post(slug) do
    Enum.find(@posts, &(&1.slug == slug))
  end

  defp normalize_filter(filter) do
    if filter in @filters do
      filter
    else
      "All"
    end
  end

  defp visible_posts(posts, category, search) do
    query = String.downcase(search)

    Enum.filter(posts, &(category_match?(&1, category) and query_match?(&1, query)))
  end

  defp category_match?(_post, "All"), do: true
  defp category_match?(post, category), do: post.category == category or category in post.tags

  defp query_match?(_post, ""), do: true

  defp query_match?(post, query) do
    searchable =
      [
        post.title,
        post.dek,
        post.category,
        post.author,
        Enum.join(post.tags, " ")
      ]
      |> Enum.join(" ")
      |> String.downcase()

    String.contains?(searchable, query)
  end

  defp result_summary([]), do: "No stories found"
  defp result_summary([_post]), do: "1 story found"
  defp result_summary(posts), do: "#{length(posts)} stories found"
end
