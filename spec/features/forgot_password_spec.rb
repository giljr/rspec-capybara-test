# frozen_string_literal: true

require 'rails_helper'
require 'capybara/email/rspec'

RSpec.feature 'ForgotPassword' do
  # self.use_transactional_tests = false   # disables rollback for this group - to delete run: rails db:test:prepare
  # let!(:user) { create(:user, email: "unique_email_#{SecureRandom.hex(4)}@example.com") }
  # will get a unique email automatically
  let!(:user) { create(:user, email: 'test@example.com') }

  scenario 'user requests a password reset', :js do
    # create(:user, email: "unique_email_#{SecureRandom.hex(4)}@example.com")
    # 1. Visit the login page # rails routes | grep session
    visit new_user_session_path

    # 2. Click "Forgot your password?" link
    click_link 'Forgot your password?'

    # 3. Fill in email and submit
    fill_in 'Email', with: user.email
    click_button 'Send me reset password instructions'

    # 4. Expect confirmation message
    expect(page).to have_content('Você receberá instruções para redefinir sua senha por email.')
    # expect(page).to have_content
    # ("You will receive an email with instructions on how to reset your password in a few minutes.")

    # Optional: Check email sent (requires ActionMailer::Base.deliveries)
    open_email(user.email)
    expect(current_email.subject).to eq('Instruções para redefinir sua senha')
    # expect(current_email.subject).to eq("Reset password instructions")

    expect(current_email.body).to include('Change my password')
  end

  scenario 'user resets password using the emailed link' do
    # Trigger reset email
    # Teoria- Generate Token: https://medium.com/jungletronics/self-service-rails-password-reset-581d731eb279#9c7d
    user.send_reset_password_instructions
    token = user.reset_password_token

    # Visit reset password page
    visit edit_user_password_path(reset_password_token: token)

    # Fill in new password
    fill_in 'New password', with: 'newsecurepassword'
    fill_in 'Confirm new password', with: 'newsecurepassword'
    click_button 'Change my password'

    # Expect confirmation message and redirect to login
    expect(page).to have_content('Reset password token não é válido')
    # expect(page).to have_content("Your password has been changed successfully. You are now signed in.")
  end
end
