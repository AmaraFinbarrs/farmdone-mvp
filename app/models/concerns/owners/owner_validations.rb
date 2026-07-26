# app/models/concerns/owners/owner_validations.rb
module Owners
  module OwnerValidations
    extend ActiveSupport::Concern

    included do
      # VALIDATIONS
      # 1. Name validations
      validates :firstname, :lastname, presence: true,
        format: { with: AppConfig::TEXT_REGEXP, message: "is invalid" }

      validates :middlename, allow_blank: true,
        format: { with: AppConfig::TEXT_REGEXP, message: "is invalid" }

      # 2. Credentials Validations
      validates :email, :mobile_number, uniqueness: true, allow_blank: true

      validates :mobile_number, allow_blank: true,
        format: { with: AppConfig::SAFE_PHONE_REGEX, message: "is invalid" }

      validates :email, allow_blank: true,
        format: { with: Devise.email_regexp, message: "is invalid" }

      # 3. Login Type validations
      validates :login_type, presence: true
      validates :login_type, inclusion: {
        in: %w[email mobile_number],
        message: "Please choose a valid sign-in method."
      }, allow_blank: true

      # Dependent Conditional Presence validations
      validates :email, presence: true, if: -> { login_type == "email" }
      validates :mobile_number, presence: true, if: -> { login_type == "mobile_number" }
      validates :country_code, presence: true, inclusion: {
        in: ->(_record) { ISO3166::Country.all.map(&:country_code).compact.uniq },
        message: "is not a valid country calling code"
      }, if: -> { login_type == "mobile_number" }

      # Enforce validation only when a password is being set or changed
      validates :password, presence: true, format: { with: AppConfig::PASSWORD_FORMAT,
        message: "must include at least one uppercase letter, one lowercase letter, one number, and one special character"
      }, if: -> { password_required? }

      # 4. Date of Birth validation
      validates :date_of_birth, presence: true

      # a. Check minimum age (16 years old)
      validates :date_of_birth, comparison: {
        less_than_or_equal_to: -> { 16.years.ago.to_date },
        message: "must be at least 16 years old"
      }

      # b. Check maximum age (Sanity check: e.g. 150 years old)
      validates :date_of_birth, comparison: {
        greater_than_or_equal_to: -> { 150.years.ago.to_date },
        message: "must be a realistic date of birth"
      }

      # 5. Location validations
      validates :country, presence: true, inclusion: {
        in: -> { ISO3166::Country.codes },
        message: "is not valid"
      }
      # a. Validate presence of state ONLY if country is present
      validates :state, presence: true, if: :country?

      # b. Custom validation to ensure state belongs to the selected country
      validate :validate_state_code_belongs_to_country, if: -> { country.present? && state.present? }

      private

      def validate_state_code_belongs_to_country
        c = ISO3166::Country.new(country)
        return unless c

        # `c.subdivisions.keys` returns an array of state codes: ["CA", "NY", "TX"...]
        valid_state_codes = c.subdivisions.keys

        # Check case-insensitively or enforce upper case (e.g. "CA")
        unless valid_state_codes.include?(state.upcase)
          errors.add(:state, "is not valid")
        end
      end
    end
  end
end
