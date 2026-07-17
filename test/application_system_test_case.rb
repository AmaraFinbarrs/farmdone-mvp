# require "test_helper"

# class ApplicationSystemTestCase < ActionDispatch::SystemTestCase
#   driven_by :selenium, using: :chrome, screen_size: [ 1400, 1400 ]
# end


require "test_helper"

class ApplicationSystemTestCase < ActionDispatch::SystemTestCase
  # Switch to normal chrome for debugging visual bugs locally
  driven_by :selenium, using: :chrome, screen_size: [ 1400, 1400 ] do |driver_options|
    # This magic block slows down every single Capybara action by a fraction of a second
    if ENV["SLOW_TEST"]
      driver_options.add_argument("--auto-open-devtools-for-tabs") # Optional: opens DevTools

      # We intercept the driver to sleep briefly before executing commands
      # Alternatively, you can use a hard sleep inside your loops (see below)
    end
  end
end
