# frozen_string_literal: true

require 'test_helper'

class UserTest < ActiveSupport::TestCase
  test 'valid lead user' do
    user = User.new(email: 'new@example.com', user_name: 'New Lead', role: :lead,
                    password: 'password123', password_confirmation: 'password123')
    assert user.valid?
  end

  test 'invalid without email' do
    user = User.new(user_name: 'No Email', role: :lead,
                    password: 'password123', password_confirmation: 'password123')
    assert_not user.valid?
    assert_includes user.errors[:email], "can't be blank"
  end

  test 'invalid without user_name' do
    user = User.new(email: 'nousername@example.com', role: :lead,
                    password: 'password123', password_confirmation: 'password123')
    assert_not user.valid?
    assert_includes user.errors[:user_name], "can't be blank"
  end

  test 'email must be unique' do
    User.create!(email: 'unique@example.com', user_name: 'First', role: :lead,
                 password: 'password123', password_confirmation: 'password123')
    duplicate = User.new(email: 'unique@example.com', user_name: 'Second', role: :lead,
                         password: 'password123', password_confirmation: 'password123')
    assert_not duplicate.valid?
    assert_includes duplicate.errors[:email], 'has already been taken'
  end

  test 'developer skips password validation' do
    lead = User.create!(email: 'lead2@example.com', user_name: 'Lead2', role: :lead,
                        password: 'password123', password_confirmation: 'password123')
    developer = User.new(email: 'devonly@example.com', user_name: 'Dev Only', role: :developer,
                         lead: lead)
    assert developer.valid?
  end

  test 'lead role enum value' do
    user = users(:lead_one)
    assert user.lead?
    assert_not user.developer?
  end

  test 'developer role enum value' do
    user = users(:developer_one)
    assert user.developer?
    assert_not user.lead?
  end
end
