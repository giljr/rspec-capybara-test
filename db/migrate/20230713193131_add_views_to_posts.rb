# frozen_string_literal: true

# Migration to add a `views` column to the `posts` table.
# This column tracks how many times a post has been viewed,
# and defaults to 0 for all new and existing posts.
class AddViewsToPosts < ActiveRecord::Migration[7.0]
  def change
    add_column :posts, :views, :integer, default: 0
  end
end
