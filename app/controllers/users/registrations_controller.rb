# frozen_string_literal: true

##
# Handles user registration and account updates for the application.
#
# This controller extends {Devise::RegistrationsController} to allow
# additional parameters during sign-up and account update actions.
# Specifically, it permits the `:name` attribute alongside the default Devise fields.
#
# == Filters
# - {#configure_sign_up_params} — permits extra parameters during sign-up.
# - {#configure_account_update_params} — permits extra parameters during account updates.
#
# == Usage
# This controller is automatically used by Devise routes under `users/registrations`.
# You typically don’t need to call its actions directly.
#
# == Examples
# Adding a `name` field to the sign-up and edit forms:
#
#   <%= f.text_field :name, placeholder: "Full name" %>
#
# == See Also
# - Devise::RegistrationsController
# - Devise strong parameter sanitization
#

module Users
  ##
  # Custom Devise registrations controller allowing extra parameters (`:name`)
  # during user sign-up and account update.
  class RegistrationsController < Devise::RegistrationsController
    before_action :configure_sign_up_params, only: [:create]
    before_action :configure_account_update_params, only: [:update]

    # GET /resource/sign_up
    # def new
    #   super
    # end

    # POST /resource
    # def create
    #   super
    # end

    # GET /resource/edit
    # def edit
    #   super
    # end

    # PUT /resource
    # def update
    #   super
    # end

    # DELETE /resource
    # def destroy
    #   super
    # end

    # GET /resource/cancel

    # Forces the session data which is usually expired after sign
    # in to be expired now. This is useful if the user wants to
    # cancel oauth signing in/up in the middle of the process,
    # removing all OAuth session data.
    # def cancel
    #   super
    # end

    # protected

    # If you have extra params to permit, append them to the sanitizer.
    def configure_sign_up_params
      devise_parameter_sanitizer.permit(:sign_up, keys: [:name])
    end

    # If you have extra params to permit, append them to the sanitizer.
    def configure_account_update_params
      devise_parameter_sanitizer.permit(:account_update, keys: [:name])
    end

    # The path used after sign up.
    # def after_sign_up_path_for(resource)
    #   super(resource)
    # end

    # The path used after sign up for inactive accounts.
    # def after_inactive_sign_up_path_for(resource)
    #   super(resource)
    # end
  end
end
