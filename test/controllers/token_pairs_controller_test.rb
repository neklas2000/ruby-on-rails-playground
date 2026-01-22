require "test_helper"

class TokenPairsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @token_pair = token_pairs(:one)
  end

  test "should get index" do
    get token_pairs_url, as: :json
    assert_response :success
  end

  test "should create token_pair" do
    assert_difference("TokenPair.count") do
      post token_pairs_url, params: { token_pair: {} }, as: :json
    end

    assert_response :created
  end

  test "should show token_pair" do
    get token_pair_url(@token_pair), as: :json
    assert_response :success
  end

  test "should update token_pair" do
    patch token_pair_url(@token_pair), params: { token_pair: {} }, as: :json
    assert_response :success
  end

  test "should destroy token_pair" do
    assert_difference("TokenPair.count", -1) do
      delete token_pair_url(@token_pair), as: :json
    end

    assert_response :no_content
  end
end
