# frozen_string_literal: true

# PostsController gerencia criação, edição, atualização e exclusão de posts.
class PostsController < ApplicationController
  before_action :set_post, only: %i[show edit update destroy]
  before_action :authenticate_user!, except: %i[show index]
  before_action :authorize_user!, only: %i[edit update destroy]

  def index
    @posts = Post.order(created_at: :desc)
  end

  def show
    @post.increment!(:views)
  end

  def new
    @post = Post.new
  end

  def edit; end

  def create
    @post = current_user.posts.build(post_params)
    save_and_respond(@post, :new, success_status: :created, success_notice: 'Post was successfully created.')
  end

  def update
    @post.assign_attributes(post_params)
    save_and_respond(@post, :edit, success_status: :ok, success_notice: 'Post was successfully updated.')
  end

  def destroy
    redirect_to @post, alert: 'Você não tem permissão para realizar essa ação' and return unless owner?(@post)

    @post.destroy
    respond_to do |format|
      format.html { redirect_to posts_url, notice: 'Post was successfully destroyed.' }
      format.json { head :no_content }
    end
  end

  private

  def save_and_respond(resource, error_view, success_status: :ok, success_notice: nil)
    respond_to do |format|
      if resource.save
        format.html { redirect_to resource, notice: success_notice || "#{resource.class} was successfully saved." }
        format.json { render :show, status: :ok, location: resource }
      else
        format.html { render error_view, status: :unprocessable_entity }
        format.json { render json: resource.errors, status: :unprocessable_entity }
      end
    end
  end

  def set_post
    @post = Post.find(params[:id])
  end

  def post_params
    params.require(:post).permit(:title, :body)
  end

  def authorize_user!
    redirect_to posts_path, alert: 'Você não tem permissão para realizar essa ação.' unless owner?(@post)
  end

  def owner?(post)
    post.user == current_user
  end
end
