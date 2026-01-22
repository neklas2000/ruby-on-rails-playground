require "test_helper"

class ProjectReportsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @project_report = project_reports(:one)
  end

  test "should get index" do
    get project_reports_url, as: :json
    assert_response :success
  end

  test "should create project_report" do
    assert_difference("ProjectReport.count") do
      post project_reports_url, params: { project_report: {} }, as: :json
    end

    assert_response :created
  end

  test "should show project_report" do
    get project_report_url(@project_report), as: :json
    assert_response :success
  end

  test "should update project_report" do
    patch project_report_url(@project_report), params: { project_report: {} }, as: :json
    assert_response :success
  end

  test "should destroy project_report" do
    assert_difference("ProjectReport.count", -1) do
      delete project_report_url(@project_report), as: :json
    end

    assert_response :no_content
  end
end
