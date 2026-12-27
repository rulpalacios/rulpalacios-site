# frozen_string_literal: true

module ApplicationHelper
  SITE_NAME = 'Raúl Palacios'

  SOCIAL_LINKS = {
    'YouTube' => 'https://www.youtube.com/@RaulPalaciosLopez',
    'GitHub' => 'https://github.com/rulpalacios',
    'LinkedIn' => 'https://linkedin.com/in/raúl-palacios-22866712b'
  }.freeze

  PLAYLISTS = {
    'Rails Fundamental' => 'PLIddmSRJEJ0uhR17K9V8r6ghnIprfMm80',
    'ReactJS' => 'PLIddmSRJEJ0vEBB6ECegg35IQ-sWjSDdo',
    'Asincronismo en JavaScript' => 'PLIddmSRJEJ0vt_Q-cKBDYk523xabDsSFe',
    'Fundamentos de Ruby' => 'PLIddmSRJEJ0vqXQG03e-WtOGsW63fI8ld',
    'Jest' => 'PLIddmSRJEJ0s3cxl5RIbDcthFc7yUzGTW'
  }.freeze

  # Company, logo, role and dates. Text that changes with the language is a hash.
  JOBS = [
    ['CIME', 'cime.svg', 'AI Engineering Lead', { es: '2026–Presente', en: '2026–Present' }],
    ['Kueski', 'kueski.svg', 'Senior Software Engineer, Full-stack', '2024–2026'],
    ['Michelada.io', 'michelada.webp', 'Senior Software Engineer', '2020–2024'],
    ['Bree', 'bree.jpeg', { es: 'CTO y cofundador', en: 'CTO and co-founder' }, '2021–2022'],
    [{ es: 'Independiente', en: 'Independent' }, 'independent.svg', 'Software Engineer, Full-stack', '2019–2020'],
    ['Kite Education', 'kite.webp', 'Software Engineer, Full-stack', '2016–2018']
  ].freeze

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

  # Rows for shared/_list: [title, url, right column]. Without a url the row is plain text.
  def post_rows
    Post.all.map { |post| [post.title, post_path(post), post_date(post)] }
  end

  def video_rows
    Video.all.map { |video| [video.title, video.url, video.duration] }
  end

  def job_rows
    JOBS.map do |job|
      company, logo, role, dates = job.map { |text| text.is_a?(Hash) ? text[page_lang] : text }
      image = image_tag("companies/#{logo}", alt: '', width: 24, height: 24, class: 'job-logo')
      text = tag.span(safe_join([company, tag.span(", #{role}", class: 'text-muted')]))
      [tag.span(safe_join([image, text]), class: 'flex items-baseline gap-3'), nil, dates]
    end
  end

  def playlist_rows
    PLAYLISTS.map { |title, id| [title, "https://www.youtube.com/playlist?list=#{id}", 'YouTube'] }
  end
end
