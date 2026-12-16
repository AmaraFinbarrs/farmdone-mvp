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

  # Validates the code with a dynamic expiry window based on login_type
  def direct_otp_valid?(input_code)
    return false if direct_otp.blank? || direct_otp_sent_at.blank?

    return false if direct_otp_sent_at < otp_valid_duration.ago

    ActiveSupport::SecurityUtils.secure_compare(direct_otp, input_code.to_s.strip)
  end

  # Clears the code after successful authentication to prevent reuse
  def clear_direct_otp!
    update!(direct_otp: nil, direct_otp_sent_at: nil)
  end

  def otp_valid_duration
    login_type == "mobile_number" ? 5.minutes : 10.minutes
  end

  def otp_expires_at
    return nil unless direct_otp_sent_at
    direct_otp_sent_at + otp_valid_duration
  end

  # Handle when otp code expires
  def direct_otp_expired?
    return true if direct_otp_sent_at.nil?

    Time.current > otp_expires_at
  end
end
