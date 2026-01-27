# frozen_string_literal: true

require 'test_helper'

class ProjectsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @user = users(:lead_one)
    @project = projects(:project_one)
    sign_in @user
  end

  test 'GET index returns success' do
    get projects_path
    assert_response :success
  end

  test 'GET new returns success' do
    get new_project_path
    assert_response :success
  end

  test 'POST create with valid params redirects to projects' do
    assert_difference('Project.count') do
      post projects_path, params: { project: { name: 'New Project' } }
    end
    assert_redirected_to projects_path
  end

  test 'POST create with invalid params renders new' do
    post projects_path, params: { project: { name: '' } }
    assert_response :unprocessable_entity
  end

  test 'GET show returns success' do
    get project_path(@project)
    assert_response :success
  end

  test 'PATCH update with valid params redirects to root' do
    patch project_path(@project), params: { project: { name: 'Renamed Proj' } }
    assert_redirected_to root_path
  end

  test 'DELETE destroy redirects to root' do
    assert_difference('Project.count', -1) do
      delete project_path(@project)
    end
    assert_redirected_to root_path
  end
end
