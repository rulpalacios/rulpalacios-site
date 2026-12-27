# frozen_string_literal: true

require 'test_helper'

class SiteTest < ActionDispatch::IntegrationTest
  setup do
    @posts_directory = Post.directory
    Post.directory = file_fixture('posts')
  end

  teardown { Post.directory = @posts_directory }

  test 'home is in Spanish and lists posts and videos' do
    get root_path

    assert_response :success
    assert_select 'html[lang=es]'
    assert_select 'h1', 'AI Engineering Lead'
    assert_select 'header a[href=?]', '/en', text: 'EN'
    assert_select '#posts a[href=?]', '/posts/publicado', text: /Post publicado\s+5 mar 2026/
    assert_select '#videos li', Video.all.size
  end

  test 'home lists jobs without links' do
    get root_path

    assert_select '#trabajo li', 6
    assert_select '#trabajo a', 0
    assert_select '#trabajo img[alt=""]', 6
    assert_select '#trabajo li', /Bree, CTO y cofundador\s+2021–2022/
    assert_select '#trabajo li', /CIME, AI Engineering Lead\s+2026–Presente/
  end

  test 'home in English' do
    get '/en'

    assert_response :success
    assert_select 'html[lang=en]'
    assert_select 'p', "I'm Raúl, based in Puebla, Mexico. I build software with AI agents."
    assert_select 'header a[href=?]', '/', text: 'ES'
    assert_select '#posts time', 'Mar 5, 2026'
    assert_select '#work li', /Bree, CTO and co-founder\s+2021–2022/
  end

  test 'the current job is in the work list but not in the metadata' do
    get '/en'

    assert_select '#work li', /CIME, AI Engineering Lead\s+2026–Present/
    assert_select 'title', text: /CIME/i, count: 0
    assert_select 'meta[content*=CIME]', 0
  end

  test 'content page lists posts, videos and courses' do
    get posts_path

    assert_response :success
    assert_select 'title', 'Posts y videos · Raúl Palacios'
    assert_select 'h2', 3
    assert_select '#cursos li', 5
  end

  test 'published post renders its Markdown, video and metadata' do
    get '/posts/publicado'

    assert_response :success
    assert_select 'h1', 'Post publicado'
    assert_select '.post-body h2', 'Una sección'
    assert_select '.post-body pre code', '<b>código</b>'
    assert_select 'article a[href=?]', 'https://www.youtube.com/watch?v=gCQXn_6K5Jo'
    assert_select 'meta[property="og:type"][content=article]'
    assert_select 'meta[name=description][content=?]', 'Descripción del post publicado.'
  end

  test 'drafts are hidden and return 404 outside development' do
    get '/posts/borrador'

    assert_response :not_found

    get posts_path

    assert_select 'a', text: /Post en borrador/, count: 0
  end

  test 'drafts are visible in development' do
    Rails.stub(:env, ActiveSupport::EnvironmentInquirer.new('development')) do
      assert_includes Post.all.map(&:slug), 'borrador'
    end
  end

  test 'unknown post returns 404' do
    get '/posts/no-existe'

    assert_response :not_found
  end

  test 'the Posts list and link disappear without published posts' do
    Post.directory = file_fixture('.').join('empty')

    [root_path, '/en', posts_path].each do |path|
      get path

      assert_response :success
      assert_select '#posts', 0
      assert_select 'nav a', text: 'Posts', count: 0
    end
  end

  test 'every post in the repository is valid' do
    @posts_directory.glob('*.md').each { |path| assert_predicate Post.new(path).body_html, :present? }
  end

  test 'courses leads to the content page' do
    get '/courses'

    assert_redirected_to '/posts'
  end

  test 'there are no other course pages' do
    ['/courses/new', '/courses/1', '/courses/1/edit'].each do |path|
      get path

      assert_response :not_found
    end

    assert_no_difference('Course.count') { post '/courses', params: { course: { title: 'Nuevo' } } }
    assert_response :not_found
  end

  test 'account pages still work' do
    get new_user_password_path

    assert_response :success
    assert_select 'html[lang=en]'
  end
end
