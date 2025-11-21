# frozen_string_literal: true

# Migration to add a `name` column to the `users` table.
# This allows storing the full name of each user in addition to their email.
class AddNameToUser < ActiveRecord::Migration[7.0]
  def change
    add_column :users, :name, :string
  end
end
