# frozen_string_literal: true

require 'rails_helper'

RSpec.describe User do
  describe 'validações' do
    it 'é válido com email e senha' do
      user = build(:user, email: "unique_email_#{SecureRandom.hex(10)}@example.com") # use FactoryBot build valid user
      # user = User.new(
      #   email: "teste@example.com",
      #   password: "password123",
      #   password_confirmation: "password123"
      # )
      expect(user).to be_valid
    end

    it 'é inválido sem email' do
      user = build(:user, email: nil) # FactoryBot: override email to be nil
      # user = User.new(password: "password123", password_confirmation: "password123")
      expect(user).not_to be_valid
      expect(user.errors[:email]).to include('não pode ficar em branco')
    end

    it 'é inválido sem senha' do
      user = build(:user, password: nil, password_confirmation: nil) # FactoryBot: override password
      # user = User.new(email: "teste@example.com")
      expect(user).not_to be_valid
      expect(user.errors[:password]).to include('não pode ficar em branco')
    end
  end
end

# Keeps i18n-friendly error expectations
# Works with your pt-BR locale setup.
#
# Activate i18n (https://guides.rubyonrails.org/i18n.html)
# gem 'rails-i18n'
# Go to config/application.rb:

# # Mapping tables and fields to your language
# config.i18n.default_locale = :'pt-BR'
