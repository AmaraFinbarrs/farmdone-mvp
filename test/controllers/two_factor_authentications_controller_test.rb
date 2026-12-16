require "test_helper"

class TwoFactorAuthenticationsControllerTest < ActionDispatch::IntegrationTest
  test "should get show" do
    get two_factor_authentication_show_url
    assert_response :success
  end

  test "should get create" do
    get two_factor_authentication_create_url
    assert_response :success
  end

  test "should get resend" do
    get two_factor_authentication_resend_url
    assert_response :success
  end
end
