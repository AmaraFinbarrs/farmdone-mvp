require "test_helper"

class OwnersApplicationControllerTest < ActionDispatch::IntegrationTest
  test "should get dashboard" do
    get owners_application_dashboard_url
    assert_response :success
  end
end
