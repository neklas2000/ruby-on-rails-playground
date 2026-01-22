require "test_helper"

class ActivityConnectionsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @activity_connection = activity_connections(:one)
  end

  test "should get index" do
    get activity_connections_url, as: :json
    assert_response :success
  end

  test "should create activity_connection" do
    assert_difference("ActivityConnection.count") do
      post activity_connections_url, params: { activity_connection: {} }, as: :json
    end

    assert_response :created
  end

  test "should show activity_connection" do
    get activity_connection_url(@activity_connection), as: :json
    assert_response :success
  end

  test "should update activity_connection" do
    patch activity_connection_url(@activity_connection), params: { activity_connection: {} }, as: :json
    assert_response :success
  end

  test "should destroy activity_connection" do
    assert_difference("ActivityConnection.count", -1) do
      delete activity_connection_url(@activity_connection), as: :json
    end

    assert_response :no_content
  end
end
