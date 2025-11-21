# frozen_string_literal: true

require 'test_helper'

class UsersControllerTest < ActionDispatch::IntegrationTest
  setup do
    @user = users(:valid_user)  # pega um usuário do fixture
  end

  test 'should get profile' do
    get user_path(@user)        # passa o id
    assert_response :success
  end
end
