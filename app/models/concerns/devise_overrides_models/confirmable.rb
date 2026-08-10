# app/models/concerns/devise_overrides_models/confirmable.rb

module DeviseOverridesModels
  module Confirmable
    extend ActiveSupport::Concern

    included do
      # Run email postponement ONLY when login_type is "email"
      before_update :postpone_email_change_until_confirmation_and_regenerate_confirmation_token,
                    if: :postpone_email_change?

      # Run mobile postponement ONLY when login_type is "mobile_number"
      before_update :postpone_mobile_change_until_confirmation_and_regenerate_confirmation_token,
                    if: :postpone_mobile_change?
    end

    class_methods do
      def confirmation_keys
        confirmation_keys = super
        confirmation_keys.delete(:staff_id) if Worker
        confirmation_keys
      end
      def required_fields(klass)
        fields = super(klass)
        fields << :unconfirmed_mobile_number if klass.reconfirmable

        fields.uniq
      end

      def confirmation_keys_for(attributes = {}, login_type)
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

      def unconfirmed_confirmation_keys_for(login_type)
        keys = [ :login_type ]
        keys << :staff_id if self == Worker

        case login_type
        when "email"
          keys << :unconfirmed_email
        when "mobile_number"
          keys.concat([ :unconfirmed_country_code, :unconfirmed_mobile_number ])
        else
          return confirmation_keys
        end

        keys.uniq
      end

      def find_by_unconfirmed_attribute_with_errors(attributes = {})
        # Permit only attribute within confirmation keys
        attributes = attributes.slice(*confirmation_keys).permit!.to_h if attributes.respond_to? :permit
        login_type = attributes[:login_type]
        unconfirmed_required_attributes = unconfirmed_confirmation_keys_for(login_type)
        puts " "
        puts "unconfirmed_required_attributes: #{unconfirmed_required_attributes}"
        puts " "
        unconfirmed_attributes = attributes.symbolize_keys
        # Populate unconfirmed attributes with previous equivalent and remove previous equivalent
        if login_type == "email"
          unconfirmed_attributes[:unconfirmed_email] = unconfirmed_attributes.delete(:email)
        elsif login_type == "mobile_number"
          unconfirmed_attributes[:unconfirmed_mobile_number] = unconfirmed_attributes.delete(:mobile_number)
          unconfirmed_attributes[:unconfirmed_country_code] = unconfirmed_attributes.delete(:country_code)
        end
        find_or_initialize_with_errors(unconfirmed_required_attributes, unconfirmed_attributes, :not_found)
      end

      def send_confirmation_instructions(attributes = {})
        # Get only the needed confirmation keys based on the attributes

        confirmable = find_by_unconfirmed_attribute_with_errors(attributes) if reconfirmable
        unless confirmable.try(:persisted?)
          confirmation_keys = confirmation_keys_for(attributes[:login_type])
           puts "I AM HEREEEEE"
          puts "confirmation_keys: #{confirmation_keys}"
          puts "attributes: #{attributes}"
          confirmable = find_or_initialize_with_errors(confirmation_keys, attributes, :not_found)
        end
        confirmable.resend_confirmation_instructions if confirmable.persisted?
        confirmable
      end
    end

    # INSTANCE METHODS

    # Send confirmation instructions by email
    def send_confirmation_instructions
      unless @raw_confirmation_token
        generate_confirmation_token!
      end

      if login_type == "email"
        opts = pending_reconfirmation? ? { to: unconfirmed_email } : {}
        send_devise_notification(:confirmation_instructions, @raw_confirmation_token, opts)
      else
        send_sms_confirmation_instructions
      end
    end

    def pending_reconfirmation?
      self.class.reconfirmable && unconfirmed_keys_present?
    end

    # Confirm a user by setting it's confirmed_at to actual time. If the user
    # is already confirmed, add an error to email field. If the user is invalid
    # add errors
    def confirm(args = {})
      pending_any_confirmation do
        if confirmation_period_expired?
          attribute = (login_type == "email") ? :email : :mobile_number
          formatted_period = Devise::TimeInflector.time_ago_in_words(self.class.confirm_within.ago)
          errors.add(attribute, :confirmation_period_expired, period: formatted_period)
          return false
        end

        self.confirmed_at = Time.now.utc

        saved = if pending_reconfirmation?
          skip_reconfirmation!

          if login_type == "email"
            self.email, self.unconfirmed_email = unconfirmed_email, nil
          else
            self.country_code, self.unconfirmed_country_code = unconfirmed_country_code, nil
            self.mobile_number, self.unconfirmed_mobile_number = unconfirmed_mobile_number, nil
          end

          # We need to validate in such cases to enforce uniqueness
          save(validate: true)
        else
          save(validate: args[:ensure_valid] == true)
        end

        after_confirmation if saved
        saved
      end
    end

    # Checks whether the record requires any confirmation.
    def pending_any_confirmation
      if !confirmed? || pending_reconfirmation?
        yield
      else
        attribute = (login_type == "email") ? :email : :mobile_number
        errors.add(attribute, :already_confirmed)
        false
      end
    end

    def send_confirmation_notification?
      confirmation_required? && !@skip_confirmation_notification && confirmable_keys_present?
    end

    def reconfirmation_required?
      self.class.reconfirmable && @reconfirmation_required && reconfirmable_keys_present?
    end

    # --- EMAIL POSTPONE CHECK ---
    def postpone_email_change?
      return false unless login_type == "email"

      postpone = self.class.reconfirmable &&
        will_save_change_to_email? &&
        !@bypass_confirmation_postpone &&
        self.email.present? &&
        (!@skip_reconfirmation_in_callback || !self.devise_email_in_database.nil?)

      @bypass_confirmation_postpone = false
      postpone
    end

    # --- MOBILE POSTPONE CHECK ---
    def postpone_mobile_change?
      return false unless login_type == "mobile_number"

      postpone = self.class.reconfirmable &&
        will_save_change_to_mobile_number? &&
        !@bypass_confirmation_postpone &&
        self.mobile_number.present? &&
        (!@skip_reconfirmation_in_callback || !self.mobile_number_in_database.nil?)

      @bypass_confirmation_postpone = false
      postpone
    end

    # --- POSTPONE EXECUTION METHODS ---
    def postpone_mobile_change_until_confirmation_and_regenerate_confirmation_token
      @reconfirmation_required = true

      unconfirmed_mobile_number_will_change!
      self.unconfirmed_country_code = self.country_code
      self.unconfirmed_mobile_number = self.mobile_number

      self.country_code = country_code_in_database
      self.mobile_number = mobile_number_in_database

      self.confirmation_token = nil
      generate_confirmation_token
    end

    # With reconfirmable, notify the original mobile_number when user first
    # requests the mobile number change, instead of when the change is confirmed.
    def mobile_number_changed_notification?
      if self.class.reconfirmable
        self.class.send_mobile_number_changed_notification && reconfirmation_required?
      else
        super
      end
    end

    private

    def confirmable_keys_present?
      (self.email.present? || self.mobile_number.present?)
    end

    def reconfirmable_keys_present?
      (self.email.present? || self.unconfirmed_email.present? ||
      self.mobile_number.present? || self.unconfirmed_mobile_number.present?)
    end

    def unconfirmed_keys_present?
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
