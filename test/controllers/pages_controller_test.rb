require "test_helper"

class PagesControllerTest < ActionDispatch::IntegrationTest
  test "should get home" do
    get home_url
    assert_response :success
  end

  test "should get app" do
    get app_url
    assert_response :success
  end

  test "should get pre_book" do
    get pre_book_url
    assert_response :success
  end

  test "should get terms_and_conditions" do
    get terms_url
    assert_response :success
  end

  test "should get privacy_policy" do
    get privacy_url
    assert_response :success
  end

  test "should get cookie_policy" do
    get cookie_url
    assert_response :success
  end

  test "should get data_protection" do
    get data_protection_url
    assert_response :success
  end
end
