# app/models/concerns/two_factor_authentication.rb

module TwoFactorAuthentication
  extend ActiveSupport::Concern

  # Generates a fresh 6-digit code and dispatches via Email or SMS
  def send_login_otp!
    code = sprintf("%06d", SecureRandom.random_number(1_000_000))

    update!(
      direct_otp: code,
      direct_otp_sent_at: Time.current
    )

    if login_type == "email"
      OwnerMailer.send_login_otp(self, code).deliver_later
    else
      SmsClient.send_login_otp(to: mobile_number, code: code)
    end
  end

  # Validates the code and enforces a strict 10-minute expiry window
  def direct_otp_valid?(input_code)
    return false if direct_otp.blank? || direct_otp_sent_at.blank?
    return false if direct_otp_sent_at < 10.minutes.ago

    ActiveSupport::SecurityUtils.secure_compare(direct_otp, input_code.to_s.strip)
  end

  # Clears the code after successful authentication to prevent reuse
  def clear_direct_otp!
    update!(direct_otp: nil, direct_otp_sent_at: nil)
  end
end
