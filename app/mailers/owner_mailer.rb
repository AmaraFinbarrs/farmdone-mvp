class OwnerMailer < ApplicationMailer
  # Subject can be set in your I18n file at config/locales/en.yml
  # with the following lookup:
  #
  #   en.owner_mailer.send_login_otp.subject
  #
  def send_login_otp(owner, code)
    @owner = owner
    @code  = code

    mail(
      to: @owner.email,
      subject: "Your Login Verification Code"
    )
  end
end
