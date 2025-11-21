# frozen_string_literal: true

FactoryBot.define do
  factory :post do
    title { Faker::Book.title }
    body  { Faker::Lorem.paragraph(sentence_count: 3) }
    user # assuming Post belongs_to :user
  end
end
