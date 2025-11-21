# frozen_string_literal: true

# Base mailer for the application.
# Sets a default sender email and mailer layout.
class ApplicationMailer < ActionMailer::Base
  default from: 'from@example.com'
  layout 'mailer'
end
