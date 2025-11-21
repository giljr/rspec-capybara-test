# frozen_string_literal: true

##
# == PagesController
#
# The +PagesController+ is a simple controller responsible for rendering
# static pages of the application, such as the home and about pages.
#
# === Actions
#
# * +home+  - Displays the home page.
# * +about+ - Displays the about page.
#
# These pages typically contain static or marketing content and do not
# require database interaction or authentication.
#
# @example Usage
#   # Routes (config/routes.rb)
#   root 'pages#home'
#   get 'about', to: 'pages#about'
#
# @see ApplicationController
#
class PagesController < ApplicationController
  # GET /
  # Renders the application's home page.
  def home; end

  # GET /about
  # Renders the about page containing general information about the site or company.
  def about; end
end
