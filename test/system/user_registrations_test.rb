require "application_system_test_case"
require "test_helpers/owner_test_helper"

class UserRegistrationsTest < ApplicationSystemTestCase
  # Mix the helper methods into this test class!
  include OwnerTestHelper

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
    assert_text "Password must include "
    sleep 3
  end

  test "owner registers with correct details and login type of email" do
    # 1. Visit your registration page
    visit new_owner_registration_path
    sleep 1

    # 2. Test Case
    owner_registration_with_passed_test_case(owners(:one))

    # Password fields
    fill_in "Password", with: "amara123)A"
    sleep 1
    fill_in "owner[password_confirmation]", with: "amara123)A"
    sleep 1

    # 3. Click Submit
    click_button "Register"
    assert_text "confirmation link"
    sleep 3
  end

  test "owner register with correct details and login type of mobile number" do
    # 1. Visit your registration page
    visit new_owner_registration_path
    sleep 1

    # 2. Test Case
    owner_registration_with_passed_test_case(owners(:two))

    # Password fields
    fill_in "Password", with: "amara123)A"
    sleep 1
    fill_in "owner[password_confirmation]", with: "amara123)A"
    sleep 1

    # 3. Click Submit
    click_button "Register"
    assert_text "confirmation link"
    sleep 3
  end

  # test do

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
