module OwnerTestHelper
  def owner_registration_with_passed_test_case(owner)
    # Text fields
    fill_in "First Name", with: owner.firstname
    sleep 1
    fill_in "Middle Name", with: owner.middlename
    sleep 1
    fill_in "Last Name", with: owner.lastname
    sleep 1
    fill_in "Date of Birth", with: owner.date_of_birth
    sleep 1

    # Select fields
    select owner.country, from: "Country:"
    sleep 1.5
    select owner.state, from: "State:"
    sleep 1.5
  
    # Radio button fields
    if owner.login_type == "email"
      choose "Email"
      # Make hidden text field visible
      assert_selector "input[type='email']", visible: true
      sleep 1
      # Fill in the now visible text field
      fill_in "Email", with: "amarafinbarrs556@gmail.com"
      sleep 1.5
    else
      choose "Phone Number"
      # Make hidden text field visible
      assert_selector "input[type='mobile_number']", visible: true
      sleep 1
      # Fill in the now visible text field
      fill_in "Phone Number", with: "08045389757"
      sleep 1.5
    end
  end
end