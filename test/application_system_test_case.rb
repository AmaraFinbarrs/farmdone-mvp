require "test_helper"

module ClearStorageWithoutWildcardOrigin
  private

  def execute_cdp(cmd, params = {})
    return super unless cmd == "Storage.clearDataForOrigin" && params[:origin] == "*"

    types = params[:storageTypes].to_s.split(",")
    super("Network.clearBrowserCookies") if types.delete("cookies")

    origin = Capybara.current_session.server&.base_url
    super(cmd, params.merge(origin: origin, storageTypes: types.join(","))) if origin && types.any?
  end
end

Capybara::Selenium::Driver::ChromeDriver.prepend(ClearStorageWithoutWildcardOrigin)

class ApplicationSystemTestCase < ActionDispatch::SystemTestCase
  browser_type = ENV["CI"] ? :headless_chrome : :chrome

  driven_by :selenium, using: browser_type, screen_size: [ 1400, 1400 ] do |driver_options|
    # You can remove `driver_options.browser_version = "157"` now
    driver_options.add_argument("--force-device-scale-factor=0.8")
    driver_options.add_argument("--high-dpi-support=0.8")

    if ENV["SLOW_TEST"]
      driver_options.add_argument("--auto-open-devtools-for-tabs")
    end

    if ENV["CI"]
      driver_options.add_argument("--no-sandbox")
      driver_options.add_argument("--disable-dev-shm-usage")
    end
  end
end
