require "test_helper"

# test/application_system_test_case.rb
class ApplicationSystemTestCase < ActionDispatch::SystemTestCase
  # 1. Determine the browser type dynamically
  # If running in GitHub Actions (CI), force headless_chrome to prevent crashes.
  # If running locally, default to normal visible :chrome (or fall back to headless if you prefer).
  browser_type = ENV["CI"] ? :headless_chrome : :chrome

  driven_by :selenium, using: browser_type, screen_size: [ 1400, 1400 ] do |driver_options|
    # Set the browser version to a known stable version for consistency across environments
    driver_options.browser_version = "157"

    # Force Chrome UI and rendered page scale down to 80% (0.8)
    driver_options.add_argument("--force-device-scale-factor=0.8")
    driver_options.add_argument("--high-dpi-support=0.8")

    # Keep your debugging hooks intact for local work
    if ENV["SLOW_TEST"]
      driver_options.add_argument("--auto-open-devtools-for-tabs") # Opens DevTools automatically
    end

    # Recommended for headless CI stability: prevents shared memory crashes in Docker/VM environments
    if ENV["CI"]
      driver_options.add_argument("--no-sandbox")
      driver_options.add_argument("--disable-dev-shm-usage")
    end
  end
end
