# frozen_string_literal: true

# Load the Rails application boot file, which sets up the environment.
require_relative 'boot'

# Load all Rails frameworks (ActiveRecord, ActionController, ActionView, etc.)
require 'rails/all'

# Require the gems listed in Gemfile, including any gems
# limited to specific groups like :test, :development, or :production.
Bundler.require(*Rails.groups)

# Main application module
module RailsBlogDemo
  # The Application class defines configuration for this Rails app.
  class Application < Rails::Application
    # Initialize configuration defaults for Rails 7.0.
    config.load_defaults 7.0

    # Application-wide configuration goes here.
    # Settings in config/environments/* take precedence over these defaults.
    #
    # Examples:
    #   config.time_zone = "Central Time (US & Canada)"
    #   config.eager_load_paths << Rails.root.join("extras")

    # Configure Rails generators to customize test framework and files created.
    config.generators do |g|
      g.test_framework :rspec,
                       fixtures: false,
                       view_specs: false,
                       helper_specs: false,
                       routing_specs: false,
                       request_specs: true,
                       controller_specs: false,
                       system_specs: true
    end

    # Set the default language/locale for the application.
    config.i18n.default_locale = :'pt-BR'
  end
end
