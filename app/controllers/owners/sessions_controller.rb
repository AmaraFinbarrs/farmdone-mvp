# frozen_string_literal: true

class Owners::SessionsController < Devise::SessionsController
  before_action :configure_sign_in_params, only: [ :create ]

  # GET /resource/sign_in
  # def new
  #   super
  # end

  # POST /resource/sign_in
  # def create
  #   super
  # end

  def create
    self.resource = warden.authenticate!(auth_options)

    if resource.otp_required_for_login?
      resource.send_login_otp!

      session[:otp_resource_id]    = resource.id
      session[:otp_resource_scope] = "owner"

      sign_out(resource) # Prevents unauthorized session access

      redirect_to two_factor_authentication_path, notice: "An OTP code has been sent."
    else
      set_flash_message!(:notice, :signed_in)
      sign_in(resource_name, resource)
      respond_with resource, location: after_sign_in_path_for(resource)
    end
  end

  # DELETE /resource/sign_out
  # def destroy
  #   super
  # end

  # protected

  # If you have extra params to permit, append them to the sanitizer.
  # def configure_sign_in_params
  #   devise_parameter_sanitizer.permit(:sign_in, keys: [:attribute])
  # end

  def configure_sign_in_params
    devise_parameter_sanitizer.permit(:sign_in) do |owner_params|
      owner_params.permit(:login_type, :email, :mobile_number, :country_code, :staff_id)
    end
  end
end
