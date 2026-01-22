require "test_helper"

class ProjectActivitiesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @project_activity = project_activities(:one)
  end

  test "should get index" do
    get project_activities_url, as: :json
    assert_response :success
  end

  test "should create project_activity" do
    assert_difference("ProjectActivity.count") do
      post project_activities_url, params: { project_activity: {} }, as: :json
    end

    assert_response :created
  end

  test "should show project_activity" do
    get project_activity_url(@project_activity), as: :json
    assert_response :success
  end

  test "should update project_activity" do
    patch project_activity_url(@project_activity), params: { project_activity: {} }, as: :json
    assert_response :success
  end

  test "should destroy project_activity" do
    assert_difference("ProjectActivity.count", -1) do
      delete project_activity_url(@project_activity), as: :json
    end

    assert_response :no_content
  end
end
