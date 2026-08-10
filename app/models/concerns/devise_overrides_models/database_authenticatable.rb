# app/models/concerns/devise_overrides_models/database_authenticatable.rb

module DeviseOverridesModels
  module DatabaseAuthenticatable
    extend ActiveSupport::Concern

    included do
      after_update :send_mobile_number_changed_notification, if: :send_mobile_number_changed_notification?
    end

    class_methods do
      def send_mobile_number_changed_notification
        true
      end
    end

    def initialize(*args, &block)
      @skip_mobile_number_changed_notification = false
      super
    end

    def skip_mobile_number_changed_notification!
      @skip_mobile_number_changed_notification = true
    end

    def send_mobile_number_changed_notification?
      self.class.send_mobile_number_changed_notification && saved_change_to_mobile_number? && !@skip_mobile_number_changed_notification
    end

    def send_mobile_number_changed_notification
      SmsClient.send_mobile_number_changed_notification(to: mobile_number_before_last_save)
    end

    # Send notification to user when password changes.
    def send_password_change_notification
      if login_type == "email"
        send_devise_notification(:password_change)
      else
        SmsClient.send_password_changed_notification(to: mobile_number)
      end
    end
  end
end
