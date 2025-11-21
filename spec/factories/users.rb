# frozen_string_literal: true

# spec/factories/users.rb

FactoryBot.define do
  factory :user do
    name { Faker::Name.name }
    sequence(:email) { |n| "user#{n}@example.com" } # safer than Faker.unique
    # email { Faker::Internet.unique.email }   # gera email único a cada chamada
    password { 'password' }
    password_confirmation { 'password' }
  end
end
