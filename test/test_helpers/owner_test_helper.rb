module OwnerTestHelper
  def owner_registration_with_passed_test_case(
    owner, existing: false, valid_names: true, date_older_than_16: true,
    date_older_than_150: false, mismatched_password: false
    )
    # Text fields
    if valid_names
      fill_in "First Name", with: owner.firstname
      fill_in "Middle Name", with: owner.middlename
      fill_in "Last Name", with: owner.lastname
    else
      fill_in "First Name", with: "John123"
      fill_in "Middle Name", with: "Alex@Home"
      fill_in "Last Name", with: "Sarah_Doe"
    end

    fill_in "Date of Birth", with: (
      date_older_than_150 ? "01-07-1800" : date_older_than_16 ? owner.date_of_birth : "01-07-2025"
    )

    # Select fields
    select owner.country, from: "Country:"
    select owner.state, from: "State:"

    # Radio button fields
    if owner.login_type == "email"
      choose "Email"
      # Make hidden text field visible
      assert_selector "input[type='email']", visible: true
      # Fill in the now visible field
      fill_in "Email", with: (existing ? owner.email : "amarafinbarrs556@gmail.com")
    else
      choose "Phone Number"
      # Make hidden text field visible
      assert_selector "input[type='tel']", visible: true
      # Fill in the now visible field
      select owner.country, from: "Country Code"
      fill_in "Phone Number", with: (existing ? owner.mobile_number : "08045389757")
    end

    # Password fields
    fill_in "Password", with: (mismatched_password ? "amara123)A" : "amara123)A")
    fill_in "owner[password_confirmation]", with: (mismatched_password ? "amara123)Aamara123)A" : "amara123)A")
  end

  def member_sign_in
    # 1. Visit your registration page
    visit new_owner_registration_path

    # 2. Test Case
    owner_registration_with_passed_test_case(owner(:one))

    # 3. Check that owner is now a member
    assert_difference "Owner.count", 1 do
      click_button "Register"
    end

    new_owner = Owner.find_by!(email: owner(:one).email)
    new_owner.confirm
  end
end
