require "application_system_test_case"
require "test_helpers/owner_test_helper"

class UserRegistrationsTest < ApplicationSystemTestCase
  # Mix the helper methods into this test class!
  include OwnerTestHelper

  # test_owner_registers_with_blank_data_and_sees_error_messages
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
    assert_text "Login type can't be blank"
    assert_text "Password can't be blank"
  end

  # test_owner_registers_with_correct_details_and_login_type_of_email
  test "owner registers with correct details and login type of email" do
    # 1. Visit your registration page
    visit new_owner_registration_path

    # 2. Test Case
    owner_registration_with_passed_test_case(owners(:one))

    # 3. Click Submit
    click_button "Register"
    assert_text "confirmation link"
  end

  # test_owner_registers_with_correct_details_and_login_type_of_mobile_number
  test "owner registers with correct details and login type of mobile number" do
    # 1. Visit your registration page
    visit new_owner_registration_path

    # 2. Test Case
    owner_registration_with_passed_test_case(owners(:two))

    # 3. Click Submit
    click_button "Register"
    assert_text "confirmation link"
  end

  # test_owner_with_login_type_email_already_a_member
  test "owner with login type email already a member" do
    # 1. Visit your registration page
    visit new_owner_registration_path
    sleep 1

    # 2. Test Case
    owner_registration_with_passed_test_case(owners(:one), existing: true)

    # 3. Click Submit
    click_button "Register"
    assert_text "already been taken"
  end

  # test_owner_with_login_type_mobile_number_already_a_member
  test "owner with login type mobile number already a member" do
    # 1. Visit your registration page
    visit new_owner_registration_path

    # 2. Test Case
    owner_registration_with_passed_test_case(owners(:two), existing: true)

    # 3. Click Submit
    click_button "Register"
    assert_text "already been taken"
  end

  # test_owner_with_email_login_with_invalid_names
  test "owner with email login with invalid names" do
    # 1. Visit your registration page
    visit new_owner_registration_path

    # 2. Test Case
    owner_registration_with_passed_test_case(owners(:one), valid_names: false)

    # 3. Click Submit
    click_button "Register"
    assert_text "Firstname"
    assert_text "Lastname"
    assert_text "Middlename"
    assert_text "is invalid"
  end

  # test_owner_with_mobile_number_login_with_invalid_names
  test "owner with mobile number login with invalid names" do
    # 1. Visit your registration page
    visit new_owner_registration_path

    # 2. Test Case
    owner_registration_with_passed_test_case(owners(:two), valid_names: false)

    # 3. Click Submit
    click_button "Register"
    assert_text "Firstname"
    assert_text "Lastname"
    assert_text "Middlename"
    assert_text "is invalid"
  end

  # test_owner_with_email_login_type_and_date_younger_than_16_years_old
  test "owner with email login type and date younger than 16 years old" do
    # 1. Visit your registration page
    visit new_owner_registration_path

    # 2. Test Case
    owner_registration_with_passed_test_case(owners(:one), date_older_than_16: false)

    # 3. Click Submit
    click_button "Register"
    assert_current_path new_owner_registration_path
  end

  # test_owner_with_mobile_number_login_type_and_date_older_than_150_years_old
  test "owner with mobile number login type and date older than 150 years old" do
    # 1. Visit your registration page
    visit new_owner_registration_path

    # 2. Test Case
    owner_registration_with_passed_test_case(owners(:two), date_older_than_150: true)

    # 3. Click Submit
    click_button "Register"
    assert_current_path new_owner_registration_path
  end

  # test_mismatched_password
  test "mismatched password" do
    # 1. Visit your registration page
    visit new_owner_registration_path

    # 2. Test Case
    owner_registration_with_passed_test_case(owners(:two), mismatched_password: true)

    # 3. Click Submit
    click_button "Register"
    assert_current_path new_owner_registration_path
  end
end
