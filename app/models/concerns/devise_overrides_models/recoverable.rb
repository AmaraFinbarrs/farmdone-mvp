# app/models/concerns/devise_overrides_models/recoverable.rb

module DeviseOverridesModels
  module Recoverable
    extend ActiveSupport::Concern

    class_methods do
      def reset_password_keys_for(attributes = {})
        raw_attributes = attributes.to_h.with_indifferent_access
        login_type = raw_attributes[:login_type]&.to_s

        keys = [ :login_type ]
        keys << :staff_id if self == Worker

        case login_type
        when "email"
          keys << :email
        when "mobile_number"
          keys.concat([ :country_code, :mobile_number ])
        else
          return reset_password_keys
        end

        keys.uniq
      end

      def send_reset_password_instructions(attributes = {})
        attributes.try(:permit!)
        reset_password_keys = reset_password_keys_for(attributes)
        recoverable = find_or_initialize_with_errors(reset_password_keys, attributes, :not_found)
        recoverable.send_reset_password_instructions if recoverable.persisted?
        recoverable
      end
    end

    def send_reset_password_instructions_notification(token)
      if login_type == "email"
        send_devise_notification(:reset_password_instructions, token, {})
      else
        send_sms_reset_password_instructions(token)
      end
    end

    private

    def send_sms_reset_password_instructions(reset_password_token)
      # 1. Generate the absolute URL matching Devise's confirm link
      url = Rails.application.routes.url_helpers.sms_reset_password_url(
        reset_password_token: reset_password_token,
        **Rails.application.config.action_mailer.default_url_options
      )

      # 2. Target unconfirmed_mobile_number if they are changing phone numbers, or fall back to mobile_number
      target_number = "+#{country_code}#{mobile_number}"

      # 3. Deliver SMS
      SmsClient.send_reset_password_instructions(to: target_number, url: url)
    end
  end
end
