# app/controllers/concerns/devise_overrides_controllers.rb

module DeviseOverridesControllers
  extend ActiveSupport::Concern

  protected

  def successfully_sent?(resource)
    notice = if Devise.paranoid
      resource.errors.clear
      :send_paranoid_instructions
    elsif resource.errors.empty?
      # Ensure login_type drives which notification message is selected
      if params.dig(resource_name, :login_type) == "mobile_number" || resource.mobile_number.present? && resource.email.blank?
        :send_sms_instructions
      else
        :send_email_instructions
      end
    end

    if notice
      set_flash_message! :notice, notice
      true
    end
  end
end
