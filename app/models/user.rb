# frozen_string_literal: true

# Represents a user in the application.
# Integrates Devise for authentication and manages associated posts.
class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable
  has_many :posts

  # Returns name if present, otherwise the email's local-part (before @)
  #
  # Example:
  #   user.name => nil
  #   user.email => "john@example.com"
  #   user.display_name => "john"
  def display_name
    name.presence || email.to_s.partition('@').first
  end
end
