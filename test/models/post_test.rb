# frozen_string_literal: true

require 'test_helper'

class PostTest < ActiveSupport::TestCase
  setup do
    @user = users(:valid_user)
    @post = Post.new(
      title: 'Meu post',
      body: 'Este é o conteúdo do post com mais de 10 caracteres.',
      user: @user
    )
  end

  test 'post válido' do
    assert @post.valid?
  end

  test 'não é válido sem título' do
    @post.title = ''
    assert_not @post.valid?
    assert_includes @post.errors[:title], 'não pode ficar em branco'
  end

  test 'não é válido sem corpo' do
    @post.body = ''
    assert_not @post.valid?
    assert_includes @post.errors[:body], 'não pode ficar em branco'
  end

  test 'título não pode ter menos de 5 caracteres' do
    @post.title = 'a' * 4
    assert_not @post.valid?
    assert_includes @post.errors[:title], 'é muito curto (mínimo 5 caracteres)'
  end

  test 'título não pode exceder 50 caracteres' do
    @post.title = 'a' * 51
    assert_not @post.valid?
    assert_includes @post.errors[:title], 'é muito longo (máximo 50 caracteres)'
  end

  test 'corpo deve ter no mínimo 10 caracteres' do
    @post.body = 'curto'
    assert_not @post.valid?
    assert_includes @post.errors[:body], 'é muito curto (mínimo 10 caracteres)'
  end
end
