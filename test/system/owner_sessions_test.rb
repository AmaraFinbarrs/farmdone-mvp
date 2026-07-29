require "application_system_test_case"

class OwnerSessionsTest < ApplicationSystemTestCase
  # test "visiting the index" do
  #   visit owner_sessions_url
  #
  #   assert_selector "h1", text: "OwnerSession"
  # end

  # test_member_signs_in
  test "member signs in" do
    owner = owners(:one)

    # Make sure the fixture is confirmed and has a known password
    owner.update!(
      password: "amara123)A",
      password_confirmation: "amara123)A",
      confirmed_at: Time.current,
      country: "NG",
      state: "EN"
    )

    # 1. Go directly to login page
    visit new_owner_session_path

    # 2. Fill in details using fixture data
    choose "Email"
    fill_in "Email", with: owner.email
    fill_in "Password", with: "amara123)A"

    # 3. Submit
    click_button "Log in"

    # 4. Assert success
    assert_text "Signed in successfully"
  end

  # test_member_signs_in_with_mobile_number
  test "member signs in with mobile number" do
    owner = owners(:two)

    # Make sure the fixture is confirmed and has a known password
    owner.update!(
      password: "amara123)A",
      password_confirmation: "amara123)A",
      confirmed_at: Time.current,
      country: "NG",
      state: "EN"
    )

    # 1. Go directly to login page
    visit new_owner_session_path

    # 2. Fill in details using fixture data
    choose "Phone Number"
    # Make hidden text field visible
    assert_selector "input[type='tel']", visible: true
    # Fill in the now visible field
    select owner.country_code, from: "Country Code"
    fill_in "Phone Number", with: owner.mobile_number

    fill_in "Password", with: "amara123)A"

    # 3. Submit
    click_button "Log in"

    # 4. Assert success
    assert_text "Signed in successfully"
  end

  # test_non_member_signs_in_with_email
  test "non member signs in with email" do
    # 1. Go directly to login page
    visit new_owner_session_path

    # 2. Fill in details using fixture data
    choose "Email"
    fill_in "Email", with: "mandibles.finbz.234@gmail.com"
    fill_in "Password", with: "amara123)A"
    sleep 1

    # 3. Submit
    click_button "Log in"
    sleep 3

    # 4. Assert success
    assert_text "Invalid"
    sleep 5
  end

  # test_non_member_signs_in_with_mobile_number
  test "non member signs in with mobile number" do
    # 1. Go directly to login page
    visit new_owner_session_path

    # 2. Fill in details using fixture data
    choose "Phone Number"
    select "+44", from: "Country Code", match: :first
    fill_in "Phone Number", with: "8033376427"
    sleep 1

    fill_in "Password", with: "amara123)A"

    # 3. Submit
    click_button "Log in"
    sleep 3

    # 4. Assert success
    assert_text "Invalid"
    sleep 5
  end
end
