# frozen_string_literal: true

Rails.application.routes.draw do
  devise_for :users, controllers: { omniauth_callbacks: 'users/omniauth_callbacks' }
  root 'landing#index'
  get 'en', to: 'landing#en', as: :english_root

  resources :posts, only: %i[index show], param: :slug

  get 'courses', to: redirect('/posts')
  resources :courses, except: :index
end
