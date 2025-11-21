# frozen_string_literal: true

require 'rails_helper'
require 'capybara/email/rspec'

RSpec.describe PostsController, type: :controller do
  # Devise helpers
  include Devise::Test::ControllerHelpers

  let(:user) { create(:user) }
  before { sign_in user }

  describe 'GET #index' do
    it 'responde com sucesso e renderiza :index', :aggregate_failures do
      get :index
      expect(response).to have_http_status(:ok)
      expect(response).to render_template(:index)
    end
  end

  describe 'GET #show' do
    let(:post_record) { create(:post, user: user) }

    it 'atribui o post requisitado a @post e renderiza :show', :aggregate_failures do
      get :show, params: { id: post_record.id }
      expect(assigns(:post)).to eq(post_record)
      expect(response).to render_template(:show)
    end
  end

  describe 'GET #new' do
    it 'atribui um novo Post a @post e renderiza :new', :aggregate_failures do
      get :new
      expect(assigns(:post)).to be_a_new(Post)
      expect(response).to render_template(:new)
    end
  end

  describe 'POST #create' do
    context 'com atributos válidos' do
      it 'salva o novo post e redireciona para show', :aggregate_failures do
        expect do
          post :create, params: { post: attributes_for(:post) }
        end.to change(Post, :count).by(1)

        expect(response).to redirect_to(Post.last)
      end
    end

    context 'com atributos inválidos' do
      it 'não salva o novo post e renderiza :new', :aggregate_failures do
        expect do
          post :create, params: { post: attributes_for(:post, title: nil) }
        end.not_to change(Post, :count)

        expect(response).to render_template(:new)
      end
    end
  end
end
