# test/controllers/two_factor_authentications_controller_test
require "test_helper"

class TwoFactorAuthenticationsControllerTest < ActionDispatch::IntegrationTest
  test "should get show" do
    get two_factor_authentication_url
    # assert_response :success
  end

  test "should get create" do
    post two_factor_authentication_url
    # assert_response :success
  end

  test "should get resend" do
    get resend_two_factor_authentication_url
    # assert_response :success
  end
end
