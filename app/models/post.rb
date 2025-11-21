# frozen_string_literal: true

# Represents a blog post created by a user, with validations for title and body.
class Post < ApplicationRecord
  validates :title, presence: true, length: { minimum: 5, maximum: 50 }
  validates :body, presence: true, length: { minimum: 10, maximum: 1000 }
  belongs_to :user
end
