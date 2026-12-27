# frozen_string_literal: true

# A YouTube video, listed in config/videos.yml or attached to a post.
Video = Data.define(:id, :title, :duration) do
  def self.all
    YAML.load_file(Rails.root.join('config/videos.yml'), symbolize_names: true).map { |attrs| new(**attrs) }
  end

  def url
    "https://www.youtube.com/watch?v=#{id}"
  end

  def thumbnail_url
    "https://i.ytimg.com/vi/#{id}/maxresdefault.jpg"
  end
end
