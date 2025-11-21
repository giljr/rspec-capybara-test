# frozen_string_literal: true

require 'test_helper'

class UserTest < ActiveSupport::TestCase
  setup do
    @user = users(:valid_user) # supondo que exista no fixture
    @user_without_name = User.new(
      email: 'teste@example.com',
      password: '12345678',
      password_confirmation: '12345678'
    )
  end

  test 'usuário válido com fixture' do
    assert @user.valid?
  end

  test 'não é válido sem email' do
    @user.email = ''
    assert_not @user.valid?
    assert_includes @user.errors[:email], 'não pode ficar em branco'
  end

  test 'display_name retorna name se presente' do
    @user.name = 'Gilberto'
    assert_equal 'Gilberto', @user.display_name
  end

  test 'display_name retorna local-part do email se name estiver vazio' do
    assert_equal 'teste', @user_without_name.display_name
  end
end
