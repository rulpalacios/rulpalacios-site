# frozen_string_literal: true

module ApplicationHelper
  SITE_NAME = 'Raúl Palacios'

  SOCIAL_LINKS = {
    'YouTube' => 'https://www.youtube.com/@RaulPalaciosLopez',
    'GitHub' => 'https://github.com/rulpalacios',
    'LinkedIn' => 'https://linkedin.com/in/raúl-palacios-22866712b',
    'X' => 'https://twitter.com/ZRaulPalacios'
  }.freeze

  PLAYLISTS = {
    'Rails Fundamental' => 'PLIddmSRJEJ0uhR17K9V8r6ghnIprfMm80',
    'ReactJS' => 'PLIddmSRJEJ0vEBB6ECegg35IQ-sWjSDdo',
    'Asincronismo en JavaScript' => 'PLIddmSRJEJ0vt_Q-cKBDYk523xabDsSFe',
    'Fundamentos de Ruby' => 'PLIddmSRJEJ0vqXQG03e-WtOGsW63fI8ld',
    'Jest' => 'PLIddmSRJEJ0s3cxl5RIbDcthFc7yUzGTW'
  }.freeze

  def english?
    page_lang == :en
  end

  def page_title
    [content_for(:title), SITE_NAME].compact.join(' · ')
  end

  def page_description
    content_for(:description) || 'Posts y videos de Raúl Palacios sobre construir software con agentes de IA.'
  end

  def page_url
    "#{request.base_url}#{request.path}"
  end

  def post_date(post)
    tag.time(l(post.date, format: :post, locale: page_lang), datetime: post.date.iso8601)
  end

  # Rows for shared/_list: [title, url, right column]
  def post_rows
    Post.all.map { |post| [post.title, post_path(post), post_date(post)] }
  end

  def video_rows
    Video.all.map { |video| [video.title, video.url, video.duration] }
  end

  def playlist_rows
    PLAYLISTS.map { |title, id| [title, "https://www.youtube.com/playlist?list=#{id}", 'YouTube'] }
  end
end
