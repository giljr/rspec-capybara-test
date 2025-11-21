# frozen_string_literal: true

##
# The UsersController manages user-related actions within the application.
#
# == Actions
# - {#profile} — Displays a user’s profile and increments their view count.
#
# == Callbacks
# - {#set_user} — Loads the user record before each action.
#
# == Example
# Accessing a profile:
#
#   GET /users/1/profile
#
class UsersController < ApplicationController
  before_action :set_user

  # Displays the user profile and increments the view counter each time it’s accessed.
  def profile
    @user.update(views: @user.views + 1)
  end

  private

  # Finds the user record based on the provided ID parameter.
  def set_user
    @user = User.find(params[:id])
  end
end
