# frozen_string_literal: true

# Migration to add a `views` column to the `users` table.
# This column can be used to track the number of times a user's profile or content has been viewed.
class AddViewsToUser < ActiveRecord::Migration[7.0]
  def change
    add_column :users, :views, :integer
  end
end
