# frozen_string_literal: true

# Capybara use
# spec/features/posts_spec.rb
require 'rails_helper'
require 'faker'

RSpec.feature 'Posts', :js do
  it 'Visit index page' do
    visit(posts_path)
    # debugging
    # print page.html
    # save_and_open_page
    # page.save_screenshot('screenshot.png')
    expect(page).to have_current_path(posts_path)
  end

  # use devise - > https://github.com/heartcombo/devise/wiki/How-To:-Test-with-Capybara

  it 'Create a Post' do
    user = create(:user, email: "unique_email_#{SecureRandom.hex(10)}@example.com") # FactoryBot cria um usuário
    login_as(user, scope: :user) # escopo Devise correto

    visit new_post_path

    post_attributes = attributes_for(:post)

    fill_in 'Title', with: post_attributes[:title]
    fill_in 'Body',  with: post_attributes[:body]

    # fill_in "Title", with: Faker::Lorem.sentence(word_count: 3)
    # fill_in "Body",  with: Faker::Lorem.paragraph(sentence_count: 2)

    click_button 'Criar Post'

    expect(page).to have_content('Post was successfully created.')
  end
end
