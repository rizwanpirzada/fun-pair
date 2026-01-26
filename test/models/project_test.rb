# frozen_string_literal: true

require 'test_helper'

class ProjectTest < ActiveSupport::TestCase
  test 'valid project' do
    project = Project.new(name: 'Valid Project')
    assert project.valid?
  end

  test 'invalid without name' do
    project = Project.new
    assert_not project.valid?
    assert_includes project.errors[:name], "can't be blank"
  end

  test 'name must be unique case insensitively' do
    Project.create!(name: 'Unique Name')
    duplicate = Project.new(name: 'unique name')
    assert_not duplicate.valid?
    assert_includes duplicate.errors[:name], 'has already been taken'
  end

  test 'name minimum length of 4' do
    project = Project.new(name: 'ABC')
    assert_not project.valid?
    assert_includes project.errors[:name], 'is too short (minimum is 4 characters)'
  end

  test 'name maximum length of 20' do
    project = Project.new(name: 'A' * 21)
    assert_not project.valid?
    assert_includes project.errors[:name], 'is too long (maximum is 20 characters)'
  end

  test 'has many sprints' do
    project = projects(:project_one)
    assert_respond_to project, :sprints
    assert_equal 2, project.sprints.count
  end
end
