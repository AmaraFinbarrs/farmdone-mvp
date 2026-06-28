require "test_helper"

class PagesControllerTest < ActionDispatch::IntegrationTest
  test "should get home" do
    get pages_home_url
    assert_response :success
  end

  test "should get app" do
    get pages_app_url
    assert_response :success
  end

  test "should get pre_book" do
    get pages_pre_book_url
    assert_response :success
  end

  test "should get terms_and_conditions" do
    get pages_terms_and_conditions_url
    assert_response :success
  end

  test "should get privacy_policy" do
    get pages_privacy_policy_url
    assert_response :success
  end

  test "should get cookie_policy" do
    get pages_cookie_policy_url
    assert_response :success
  end

  test "should get data_protection" do
    get pages_data_protection_url
    assert_response :success
  end
end
