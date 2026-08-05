# app/models/concerns/devise_overrides_models/confirmable.rb

module DeviseOverridesModels
  module Confirmable
    extend ActiveSupport::Concern

    class_methods do
    end

    # INSTANCE METHODS

    # Send confirmation instructions by email
    def send_confirmation_instructions
      unless @raw_confirmation_token
        generate_confirmation_token!
      end

      if email.present?
        opts = pending_reconfirmation? ? { to: unconfirmed_email } : {}
        send_devise_notification(:confirmation_instructions, @raw_confirmation_token, opts)
      else
        send_sms_confirmation_instructions
      end
    end

    def pending_reconfirmation?
      self.class.reconfirmable && unconfirmed_keys?
    end

    protected

    def send_confirmation_notification?
      confirmation_required? && !@skip_confirmation_notification && confirmable_keys_present?
    end

    def reconfirmation_required?
      self.class.reconfirmable && @reconfirmation_required && reconfirmable_keys_present?
    end

    private

    def confirmable_keys_present?
      (self.email.present? || self.mobile_number.present?)
    end

    def reconfirmable_keys_present?
      (self.email.present? || self.unconfirmed_email.present? ||
      self.mobile_number.present? || self.unconfirmed_mobile_number.present?)
    end

    def unconfirmed_keys?
      (self.unconfirmed_email.present? || self.unconfirmed_mobile_number.present?)
    end

    def send_sms_confirmation_instructions
      # 1. Generate the absolute URL matching Devise's confirm link
      url = Rails.application.routes.url_helpers.sms_confirm_url(
        confirmation_token: @raw_confirmation_token,
        **Rails.application.config.action_mailer.default_url_options
      )

      # 2. Target unconfirmed_mobile_number if they are changing phone numbers, or fall back to mobile_number
      target_number = pending_reconfirmation? ? unconfirmed_mobile_number : mobile_number

      # 3. Deliver SMS
      SmsClient.send_confirmation_instructions(to: target_number, url: url)
    end
  end
end
