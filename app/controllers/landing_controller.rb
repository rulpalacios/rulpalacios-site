# frozen_string_literal: true

class LandingController < ApplicationController
  def index; end

  def en; end

  private

  def page_lang
    action_name == 'en' ? :en : :es
  end
end
