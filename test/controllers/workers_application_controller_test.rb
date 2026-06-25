require "test_helper"

class WorkersApplicationControllerTest < ActionDispatch::IntegrationTest
  test "should get dashboard" do
    get workers_application_dashboard_url
    assert_response :success
  end
end
