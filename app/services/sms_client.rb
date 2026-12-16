# app/services/sms_client.rb
class SmsClient
  class << self
    def send_sms(to:, body:)
      if Rails.env.production?
        # Call real API (e.g. Twilio)
        twilio_client.messages.create(
          from: ENV["TWILIO_PHONE_NUMBER"],
          to: to,
          body: body
        )
      else
        # In development/test, log it to terminal and store it!
        Rails.logger.info "[SMS SENT] To: #{to} | Body: #{body}"
        messages << { to: to, body: body }
      end
    end

    def send_reset_password_instructions(to:, url:)
      body = "Reset your password using this link: #{url}"
      send_sms(to: to, body: body)
    end

    def send_password_changed_notification(to:)
      body = "We're contacting you to notify you that your password has been changed."
      send_sms(to: to, body: body)
    end

    def send_mobile_number_changed_notification
      body = "We're contacting you to notify you that your phone number has been changed."
      send_sms(to: to, body: body)
    end

    def send_confirmation_instructions(to:, url:)
      body = "Confirm your account using this link: #{url}"
      send_sms(to: to, body: body)
    end

    def send_unlock_instructions(to:, url:)
      body = "Unlock your account using this link: #{url}"
      send_sms(to: to, body: body)
    end

    def send_login_otp(to:, code:)
      body = "You OTP is #{code}"
      send_sms(to: to, body: body)
    end

    def messages
      @messages ||= []
    end

    def clear_messages
      @messages = []
    end

    private

    def twilio_client
      Twilio::REST::Client.new(ENV["TWILIO_SID"], ENV["TWILIO_AUTH_TOKEN"])
    end
  end
end
