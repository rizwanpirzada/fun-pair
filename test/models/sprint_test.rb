# frozen_string_literal: true

require 'test_helper'

class SprintTest < ActiveSupport::TestCase
  test 'valid sprint' do
    sprint = Sprint.new(name: 'Sprint X', project: projects(:project_one))
    assert sprint.valid?
  end

  test 'invalid without name' do
    sprint = Sprint.new(project: projects(:project_one))
    assert_not sprint.valid?
    assert_includes sprint.errors[:name], "can't be blank"
  end

  test 'name must be unique' do
    sprint = Sprint.new(name: 'Sprint 1', project: projects(:project_two))
    assert_not sprint.valid?
    assert_includes sprint.errors[:name], 'has already been taken'
  end

  test 'belongs to project' do
    sprint = sprints(:sprint_one)
    assert_equal projects(:project_one), sprint.project
  end
end
