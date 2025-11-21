# frozen_string_literal: true

# Migration to update the `views` column in the `users` table.
# Sets a default value of 0 for `views` to ensure new users start with zero views.
class ChangeViewsForUsers < ActiveRecord::Migration[7.0]
  def change
    change_column :users, :views, :integer, default: 0
    # Example usage:
    # change_column("admin_users", "email", :string, limit: 25)
  end
end
