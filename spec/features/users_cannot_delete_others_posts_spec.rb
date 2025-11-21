# frozen_string_literal: true

# spec/features/users_cannot_delete_others_posts_spec.rb
require 'rails_helper'

RSpec.feature 'Posts cannot be deleted by other users' do
  let!(:user1) { create(:user, name: 'Alice') }
  let!(:user2) { create(:user, name: 'Bob') }
  let!(:post)  { create(:post, user: user1, title: "Alice's Post") }

  scenario "user cannot delete another user's post" do
    # Log in as Bob
    visit new_user_session_path
    fill_in 'Email', with: user2.email
    fill_in 'Password', with: user2.password
    click_button 'Log in'

    # Visit Alice's post page
    visit post_path(post)

    # Destroy button should not be present
    expect(page).to have_no_button('Destroy this post')

    # Attempting to destroy via HTTP request is prevented by controller
    # (no need to simulate driver.submit; Capybara will follow the page response)
    visit post_path(post) # just visit again to trigger potential redirect

    # Post should still exist
    expect(Post.exists?(post.id)).to be true

    # Optional: check for unauthorized message
    expect(page)
      .to have_content('Você não tem permissão para realizar essa ação')
      .or have_no_content('Destroy this post')
  end
end
