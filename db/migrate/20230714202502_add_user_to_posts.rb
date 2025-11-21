# frozen_string_literal: true

# Migration to add a reference from posts to users.
# This establishes a foreign key relationship, ensuring that each post
# belongs to a valid user. The `null: false` constraint enforces that
# every post must be associated with a user.
class AddUserToPosts < ActiveRecord::Migration[7.0]
  def change
    add_reference :posts, :user, null: false, foreign_key: true
  end
end
