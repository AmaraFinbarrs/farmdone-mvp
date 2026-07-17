require "application_system_test_case"

class UserRegistrationsTest < ApplicationSystemTestCase
  test "owner registers with blank data and sees error messages" do
    # Step 1: Owner visits registration page
    visit new_owner_registration_path

    # Step 2: Then, clicks submit
    click_button "Register"

    # Receives error messages for all fields
    assert_text "Firstname can't be blank"
    assert_text "Lastname can't be blank"
    assert_text "Date of birth can't be blank"
    assert_text "Country can't be blank"
    assert_text "State can't be blank"
    assert_text "Login type can't be blank"
    assert_text "Password must include at least one uppercase letter, one lowercase letter, one number, and one special character"
    sleep 3
  end

  # test "Owner cannot register with invalid data and sees error messages" do
  #   # 1. Visit your registration page
  #   visit new_owner_registration_path
  #   sleep 1.5

  #   # 2. Test Case: Blank/Invalid Email & Short Password
  #   fill_in "First Name", with: "123456"
  #   fill_in "Middle Name", with: "123456"
  #   fill_in "Last Name", with: "123456"
  #   fill_in "Date of Birth", with: "==="
  #   select "Nigeria", from: "Country:"
  #   sleep 1.5
  #   select "Enugu", from: "State:"
  #   sleep 1.5
  #   # 1. Choose the radio button
  #   choose "Email"

  #   # 2. Assert that the correct text field is now visible before filling it in
  #   # (Capybara will automatically wait up to 2 seconds for this to appear)
  #   assert_selector "input[type='email']", visible: true

  #   # 3. Proceed with filling it out
  #   fill_in "Email", with: "not-a-valid"
  #   sleep 1.5

  #   fill_in "Password", with: "1234567"
  #   fill_in "Confirm Password", with: "1234567" # Password mismatch
  #   sleep 1.5

  #   click_button "Register"

  #   sleep 3

  #   # 3. Assertions: Check that the user is still on the same page and sees validation errors
  #   # assert_current_path new_owner_registration_path

  #   # 1. Find the email input field
  #   email_field = find('input[type="email"]')

  #   # 2. Grab its native browser validation message
  #   validation_message = email_field.native.property("validationMessage")

  #   # 3. Assert that it matches the browser text exactly
  #   assert_equal "Please include an '@' in the email address. 'not-a-valid' is missing an '@'.", validation_message
  #   sleep 1.5

  #   fill_in "Email", with: "not@gmail.com"
  #   sleep 1.5

  #   click_button "Register"
  #   sleep 3

  #   flunk "This test was explicitly failed here."

  #   # assert_text "Middlename is invalid"
  #   # assert_text "Lastname is invalid"
  #   # assert_text "Date of Birth is invalid"
  #   # assert_text "Country is invalid"
  #   # assert_text "State is invalid"
  #   # assert_text "Login Type is invalid"
  #   # assert_text "Email is invalid"
  #   # assert_text "Password must include at least one uppercase letter, one lowercase letter, one number, and one special character"
  #   sleep 2
  # end
end
