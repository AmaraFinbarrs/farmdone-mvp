module TwoFactorAuthenticationsHelper
  def masked_otp_destination(resource)
    if resource.respond_to?(:login_type) && resource.login_type == "email"
      # e.g., user@example.com -> u***@example.com
      email = resource.email
      username, domain = email.split("@")
      "#{username[0]}***@#{domain}"
    elsif resource.respond_to?(:mobile_number) && resource.mobile_number.present?
      # e.g., +1234567890 -> ******7890
      resource.mobile_number.last(4).rjust(resource.mobile_number.length, "*")
    else
      "your registered contact channel"
    end
  end
end
