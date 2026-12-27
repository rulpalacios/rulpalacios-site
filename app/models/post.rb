# frozen_string_literal: true

# A post is a Markdown file with YAML front matter: content/posts/<slug>.md
class Post
  FRONT_MATTER = /\A---\s*\n(?<meta>.*?)\n---\s*\n(?<body>.*)\z/m

  # Makes code blocks reachable by keyboard, since they scroll horizontally.
  class Renderer < Redcarpet::Render::HTML
    def block_code(code, _language)
      %(<pre tabindex="0"><code>#{ERB::Util.html_escape(code)}</code></pre>\n)
    end
  end

  class_attribute :directory, default: Rails.root.join('content/posts')

  attr_reader :slug, :title, :date, :description, :video

  class << self
    # Newest first. Drafts are only listed in development.
    def all
      posts = directory.glob('*.md').map { |path| new(path) }
      posts.reject!(&:draft?) unless Rails.env.development?
      posts.sort_by(&:date).reverse
    end

    def find(slug)
      all.find { |post| post.slug == slug } ||
        raise(ActiveRecord::RecordNotFound, "Couldn't find Post #{slug.inspect}")
    end
  end

  def initialize(path)
    content = path.read(encoding: 'UTF-8').match(FRONT_MATTER) || raise(ArgumentError, "#{path} has no front matter")
    meta = YAML.safe_load(content[:meta], permitted_classes: [Date], symbolize_names: true)

    @slug = path.basename('.md').to_s
    @title, @date, @description = meta.fetch_values(:title, :date, :description)
    @draft = meta.fetch(:draft, false)
    @video = Video.new(**meta[:video]) if meta[:video]
    @markdown = content[:body]
  end

  def draft?
    @draft
  end

  def to_param
    slug
  end

  def body_html
    Redcarpet::Markdown.new(Renderer, fenced_code_blocks: true, autolink: true, tables: true).render(@markdown)
  end
end
