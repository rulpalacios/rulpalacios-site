# frozen_string_literal: true

class ApplicationController < ActionController::Base
  helper_method :page_lang

  private

  # The login screens are Devise's, in English. Everything else is in Spanish unless a controller says otherwise.
  def page_lang
    devise_controller? ? :en : :es
  end
end
