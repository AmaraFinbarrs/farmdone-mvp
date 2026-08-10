# app/models/concerns/devise_overrides_models/authenticatable.rb

module DeviseOverridesModels
  module Authenticatable
    extend ActiveSupport::Concern

    # Class methods
    class_methods do
      # Override Devise's lookup to find an Owner by email OR mobile_number
      def build_auth_conditions(tainted_conditions)
        filtered_params = devise_parameter_filter.filter(tainted_conditions)
        login_type = filtered_params.delete(:login_type)&.to_s

        # Extract keys relevant to the specified login_type
        auth_conditions = case login_type
        when "email"
          filtered_params.slice(:email, :unconfirmed_email)
        when "mobile_number"
          filtered_params.slice(:country_code, :mobile_number, :unconfirmed_mobile_number, :unconfirmed_country_code)
        else
          filtered_params.compact
        end

        # Append staff_id if the model is a Worker
        if self == Worker && filtered_params[:staff_id].present?
          auth_conditions[:staff_id] = filtered_params[:staff_id]
        end

        auth_conditions
      end

      # 2. Devise override: Calls the builder and queries the database adapter
      def find_first_by_auth_conditions(tainted_conditions, opts = {})
        auth_conditions = build_auth_conditions(tainted_conditions)
        to_adapter.find_first(auth_conditions.merge(opts))
      end

      def find_or_initialize_with_errors(required_attributes, attributes, error = :invalid)
        attributes.try(:permit!)
        raw_attributes = attributes.to_h.with_indifferent_access
        puts " "
        puts "raw_attributesU: #{raw_attributes}"

        # 1. Filter out blank values for required attributes
        auth_attributes = raw_attributes.slice(*required_attributes)
                                        .delete_if { |_, v| v.blank? }

        puts "auth_attributes: #{auth_attributes}"
        puts "required_attributes: #{required_attributes}"
        # 2. Query DB if all required fields for this request are present
        if auth_attributes.size == required_attributes.size
          record = find_first_by_auth_conditions(auth_attributes)
          puts "record #{record.inspect}"
          return record if record
        end

        # 3. Not found or missing fields: return new object with default validation errors
        new(devise_parameter_filter.filter(raw_attributes)).tap do |record|
          # Run standard model validations (adds default presence/invalid errors)
          record.validate

          # If all fields were present but no record matched in DB, add the lookup error
          if auth_attributes.size == required_attributes.size
            # Attach the lookup error (:not_found / :invalid) to the actual target attribute(s)
            target_keys = required_attributes - [ :login_type, :country_code, :unconfirmed_country_code ]
            puts "target_keys: #{target_keys}"
            target_keys.each { |key| record.errors.add(key, error) }
            puts "Error: #{record.errors.messages}"
            puts " "
          end
        end
      end
    end

    private

    # Don't break Devise's internal password checks on standard logins
    def password_required?
      new_record? || password.present? || password_confirmation.present?
    end

    def email_required?
      false
    end
  end
end
