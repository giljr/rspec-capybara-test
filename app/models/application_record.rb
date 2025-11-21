# frozen_string_literal: true

# Base class for all Active Record models in the application.
# Inherits common behavior and configurations for database models.
class ApplicationRecord < ActiveRecord::Base
  primary_abstract_class
end
