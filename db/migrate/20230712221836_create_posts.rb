# frozen_string_literal: true

# Migration to create the `posts` table in the database.
# This table stores blog posts with a title, body, and timestamps.
class CreatePosts < ActiveRecord::Migration[7.0]
  def change
    create_table :posts do |t|
      # The post's title
      t.string :title

      # The main content of the post
      t.text :body

      # Automatically adds `created_at` and `updated_at` columns
      t.timestamps
    end
  end
end
