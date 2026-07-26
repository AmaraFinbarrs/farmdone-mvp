# app/models/concerns/owners/devise_overrides.rb
module Owners
  module DeviseOverrides
    extend ActiveSupport::Concern

    # Instance methods (like custom password or confirmation behavior)
    included do
      # Example: Customizing password requirements or email updates
    end

    # Class methods
    class_methods do
      # Override Devise's lookup to find an Owner by email OR mobile_number
      def find_first_by_auth_conditions(tainted_conditions, opts = {})
        # 1. Sanitize keys through Devise parameter filter
        filtered_params = devise_parameter_filter.filter(tainted_conditions)

        login_type = filtered_params.delete(:login_type)&.to_s

        # 2. Extract only keys relevant to the selected login_type
        auth_conditions = case login_type
        when "email"
          filtered_params.slice(:email)
        when "mobile_number"
          filtered_params.slice(:country_code, :mobile_number)
        else
          # Fallback: keep non-nil attributes (standard Devise behavior)
          filtered_params.compact
        end

        # 3. Perform standard Devise adapter lookup
        to_adapter.find_first(auth_conditions.merge(opts))
      end
    end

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

    protected

    def send_confirmation_notification?
      confirmation_required? && !@skip_confirmation_notification && confirmable_keys_present?
    end

    def reconfirmation_required?
      self.class.reconfirmable && @reconfirmation_required && reconfirmable_keys_present?
    end

    def pending_reconfirmation?
      self.class.reconfirmable && unconfirmed_keys?
    end

    private

    # Don't break Devise's internal password checks on standard logins
    def password_required?
      new_record? || password.present? || password_confirmation.present?
    end

    def email_required?
      false
    end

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
