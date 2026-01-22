require "test_helper"

class UploadedFilesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @uploaded_file = uploaded_files(:one)
  end

  test "should get index" do
    get uploaded_files_url, as: :json
    assert_response :success
  end

  test "should create uploaded_file" do
    assert_difference("UploadedFile.count") do
      post uploaded_files_url, params: { uploaded_file: {} }, as: :json
    end

    assert_response :created
  end

  test "should show uploaded_file" do
    get uploaded_file_url(@uploaded_file), as: :json
    assert_response :success
  end

  test "should update uploaded_file" do
    patch uploaded_file_url(@uploaded_file), params: { uploaded_file: {} }, as: :json
    assert_response :success
  end

  test "should destroy uploaded_file" do
    assert_difference("UploadedFile.count", -1) do
      delete uploaded_file_url(@uploaded_file), as: :json
    end

    assert_response :no_content
  end
end
