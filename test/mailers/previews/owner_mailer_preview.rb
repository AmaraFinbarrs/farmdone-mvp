# Preview all emails at http://localhost:3000/rails/mailers/owner_mailer
class OwnerMailerPreview < ActionMailer::Preview
  # Preview this email at http://localhost:3000/rails/mailers/owner_mailer/send_login_otp
  def send_login_otp
    # Pass mock arguments so the preview renders cleanly
    owner = Owner.new(email: "test@example.com", firstname: "John")
    code  = "123456"

    OwnerMailer.send_login_otp(owner, code)
  end
end
