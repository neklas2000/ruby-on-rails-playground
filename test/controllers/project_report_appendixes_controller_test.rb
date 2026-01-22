require "test_helper"

class ProjectReportAppendixesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @project_report_appendix = project_report_appendixes(:one)
  end

  test "should get index" do
    get project_report_appendixes_url, as: :json
    assert_response :success
  end

  test "should create project_report_appendix" do
    assert_difference("ProjectReportAppendix.count") do
      post project_report_appendixes_url, params: { project_report_appendix: {} }, as: :json
    end

    assert_response :created
  end

  test "should show project_report_appendix" do
    get project_report_appendix_url(@project_report_appendix), as: :json
    assert_response :success
  end

  test "should update project_report_appendix" do
    patch project_report_appendix_url(@project_report_appendix), params: { project_report_appendix: {} }, as: :json
    assert_response :success
  end

  test "should destroy project_report_appendix" do
    assert_difference("ProjectReportAppendix.count", -1) do
      delete project_report_appendix_url(@project_report_appendix), as: :json
    end

    assert_response :no_content
  end
end
