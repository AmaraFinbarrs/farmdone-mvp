# app/models/concerns/devise_overrides_models/lockable.rb

module DeviseOverridesModels
  module Lockable
    extend ActiveSupport::Concern

    # Delegate instance-level calls to the class implementation
    delegate :lock_strategy_enabled?, :unlock_strategy_enabled?, to: :class

    def lock_access!(opts = {})
      self.locked_at = Time.now.utc
      if unlock_strategy_enabled?(:login_type) && opts.fetch(:send_instructions, true)
        send_unlock_instructions
      else
        save(validate: false)
      end
    end

    def send_unlock_instructions
      raw, enc = Devise.token_generator.generate(self.class, :unlock_token)
      self.unlock_token = enc
      save(validate: false)

      if login_type == "email"
        send_devise_notification(:unlock_instructions, raw, {})
      elsif login_type == "mobile_number"
        send_sms_unlock_instructions(raw)
      end

      # Return the raw token to be used in the email or SMS
      raw
    end

    # Checks whether the record is locked or not, yielding to the block
    # if it's locked, otherwise adds an error to email.
    def if_access_locked
      if access_locked?
        yield
      else
        attribute = (login_type == "email") ? :email : :mobile_number
        errors.add(attribute, :not_locked)
        false
      end
    end

    def send_sms_unlock_instructions(unlock_token)
      url = Rails.application.routes.url_helpers.sms_unlock_url(
        unlock_token: unlock_token,
        **Rails.application.config.action_mailer.default_url_options
      )

      target_number = "+#{country_code}#{mobile_number}"

      SmsClient.send_unlock_instructions(to: target_number, url: url)
    end

    class_methods do
      BOTH_STRATEGIES = [ :time, :login_type ].freeze

      def unlock_keys_for(attributes = {})
        raw_attributes = attributes.to_h.with_indifferent_access
        login_type = raw_attributes[:login_type]&.to_s

        keys = []
        keys << :staff_id if self == Worker

        case login_type
        when "email"
          keys << :email
        when "mobile_number"
          keys.concat([ :country_code, :mobile_number ])
        else
          return unlock_keys
        end

        keys.uniq
      end

      def send_unlock_instructions(attributes = {})
        unlock_keys = unlock_keys_for(attributes)
        lockable = find_or_initialize_with_errors(unlock_keys, attributes, :not_found)
        lockable.resend_unlock_instructions if lockable.persisted?
        lockable
      end

      # Handles both Devise router routing checks (:email)
      # and application logic checks (:login_type)
      def unlock_strategy_enabled?(strategy)
        # For tightly coupled Devise code with strategy :email
        strategy = :login_type if strategy == :email

        unlock_strategy == strategy ||
          (unlock_strategy == :both && BOTH_STRATEGIES.include?(strategy))
      end
    end
  end
end
