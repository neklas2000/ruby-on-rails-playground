require "test_helper"

class ProjectMembersControllerTest < ActionDispatch::IntegrationTest
  setup do
    @project_member = project_members(:one)
  end

  test "should get index" do
    get project_members_url, as: :json
    assert_response :success
  end

  test "should create project_member" do
    assert_difference("ProjectMember.count") do
      post project_members_url, params: { project_member: {} }, as: :json
    end

    assert_response :created
  end

  test "should show project_member" do
    get project_member_url(@project_member), as: :json
    assert_response :success
  end

  test "should update project_member" do
    patch project_member_url(@project_member), params: { project_member: {} }, as: :json
    assert_response :success
  end

  test "should destroy project_member" do
    assert_difference("ProjectMember.count", -1) do
      delete project_member_url(@project_member), as: :json
    end

    assert_response :no_content
  end
end
