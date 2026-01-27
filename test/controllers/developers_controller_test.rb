# frozen_string_literal: true

require 'test_helper'

class DevelopersControllerTest < ActionDispatch::IntegrationTest
  setup do
    @lead = users(:lead_one)
    @developer = users(:developer_one)
    sign_in @lead
  end

  test 'GET index returns success' do
    get developers_path
    assert_response :success
  end

  test 'GET new returns success' do
    get new_developer_path
    assert_response :success
  end

  test 'POST create with valid params redirects to root' do
    assert_difference('User.count') do
      post developers_path, params: { user: { email: 'newdev@example.com', user_name: 'New Dev', role: :developer } }
    end
    assert_redirected_to root_path
  end

  test 'POST create with invalid params renders new' do
    post developers_path, params: { user: { email: '', user_name: '', role: :developer } }
    assert_response :unprocessable_entity
  end

  test 'DELETE destroy redirects to root' do
    assert_difference('User.count', -1) do
      delete developer_path(@developer)
    end
    assert_redirected_to root_path
  end
end
