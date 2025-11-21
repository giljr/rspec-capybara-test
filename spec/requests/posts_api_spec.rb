# frozen_string_literal: true

require 'rails_helper'
# rails g rspec:request posts_api
# Run by file: rspec spec/requests/posts_api_spec.rb
# Run by tag: rspec --tag get_id --format doc

RSpec.describe 'Model: Post', type: :request do
  let(:user) { create(:user, email: Faker::Internet.unique.email) }
  let!(:post_record) { create(:post, user: user) } # one post for GET, PATCH, DELETE

  let(:headers) do
    {
      'ACCEPT' => 'application/json',
      'CONTENT_TYPE' => 'application/json'
    }
  end

  before { login_as(user, scope: :user) }

  # ---------------- GET /posts ----------------
  describe 'GET /posts', :get_all do
    it 'TEST1 - 200 OK' do
      get posts_path
      expect(response).to have_http_status(:ok)
    end
  end

  # ---------------- GET /posts.json ----------------
  describe 'GET /posts.json', :get_json do
    it 'TEST2 - 200 OK' do
      get posts_path(format: :json)

      expect(response).to have_http_status(:ok)
      expect(response.body).to include_json([
                                              {
                                                id: post_record.id,
                                                title: post_record.title,
                                                body: post_record.body
                                              }
                                            ])
    end
  end

  # ---------------- GET /posts/:id.json ----------------
  describe 'GET /posts/:id.json', :get_id do
    it 'TEST3 - 200 OK' do
      get post_path(post_record, format: :json)

      expect(response).to have_http_status(:ok)
      expect(response.body).to include_json(
        id: post_record.id,
        title: be_a(String),
        body: be_a(String)
      )
    end
  end

  # ---------------- POST /posts.json ----------------
  describe 'POST /posts.json', :post_all do
    it 'TEST4 - 200 OK' do
      posts_params = attributes_for(:post) # do NOT include user_id

      post posts_path(format: :json),
           params: { post: posts_params }.to_json,
           headers: headers

      expect(response).to have_http_status(:ok)
      expect(response.body).to include_json(
        id: /\d/,
        title: posts_params[:title],
        body: posts_params[:body]
      )
    end
  end

  # ---------------- PATCH /posts/:id.json ----------------
  describe 'PATCH /posts/:id.json', :patch_one do
    it 'TEST5 - 200 OK' do
      updated_title = "#{post_record.title} - ATUALIZADO"

      patch post_path(post_record, format: :json),
            params: { post: { title: updated_title, body: post_record.body } }.to_json,
            headers: headers

      expect(response).to have_http_status(:ok)
      expect(response.body).to include_json(
        id: post_record.id,
        title: updated_title,
        body: post_record.body
      )
    end
  end

  # ---------------- DELETE /posts/:id.json ----------------
  describe 'DELETE /posts/:id.json', :delete_one do
    it 'TEST6 - 204 No Content' do
      expect do
        delete post_path(post_record, format: :json), headers: headers
      end.to change(Post, :count).by(-1)

      expect(response).to have_http_status(:no_content)
    end
  end

  # ---------------- JSON SCHEMA ----------------
  describe 'JSON Schema validation', :schema_one do
    it 'TEST7 - 200 OK' do
      get post_path(post_record, format: :json)
      expect(response).to match_response_schema('post')
    end
  end
end
