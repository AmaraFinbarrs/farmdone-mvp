# test/mailers/owner_mail
require "test_helper"
require "test_helpers/owner_test_helper"

class OwnerMailerTest < ActionMailer::TestCase
  test "send_login_otp" do
    owner = owners(:one)
    mail = OwnerMailer.send_login_otp(owner, "123456")
    assert_equal "Your Login Verification Code", mail.subject
    assert_equal [ owner.email ], mail.to
    assert_equal [ "no-reply@farmdone.com" ], mail.from
    assert_match "123456", mail.body.encoded
  end
end
