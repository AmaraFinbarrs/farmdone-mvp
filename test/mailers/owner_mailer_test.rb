require "test_helper"

class OwnerMailerTest < ActionMailer::TestCase
  test "send_login_otp" do
    mail = OwnerMailer.send_login_otp
    assert_equal "Send login otp", mail.subject
    assert_equal [ "to@example.org" ], mail.to
    assert_equal [ "from@example.com" ], mail.from
    assert_match "Hi", mail.body.encoded
  end
end
