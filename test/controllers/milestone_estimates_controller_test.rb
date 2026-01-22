require "test_helper"

class MilestoneEstimatesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @milestone_estimate = milestone_estimates(:one)
  end

  test "should get index" do
    get milestone_estimates_url, as: :json
    assert_response :success
  end

  test "should create milestone_estimate" do
    assert_difference("MilestoneEstimate.count") do
      post milestone_estimates_url, params: { milestone_estimate: {} }, as: :json
    end

    assert_response :created
  end

  test "should show milestone_estimate" do
    get milestone_estimate_url(@milestone_estimate), as: :json
    assert_response :success
  end

  test "should update milestone_estimate" do
    patch milestone_estimate_url(@milestone_estimate), params: { milestone_estimate: {} }, as: :json
    assert_response :success
  end

  test "should destroy milestone_estimate" do
    assert_difference("MilestoneEstimate.count", -1) do
      delete milestone_estimate_url(@milestone_estimate), as: :json
    end

    assert_response :no_content
  end
end
