# frozen_string_literal: true

class Owners::SessionsController < Devise::SessionsController
  before_action :configure_sign_in_params, only: [:create]

  # GET /resource/sign_in
  # def new
  #   super
  # end

  # POST /resource/sign_in
  # def create
  #   super
  # end

  # DELETE /resource/sign_out
  # def destroy
  #   super
  # end

  # protected

  # If you have extra params to permit, append them to the sanitizer.
  # def configure_sign_in_params
  #   devise_parameter_sanitizer.permit(:sign_in, keys: [:attribute])
  # end

  def configure_sign_up_params
    # 1. Base keys shared by ALL registration types
    common_keys = [ :login_type ]

    # 2. Add keys based on login type
    extra_keys = if params.dig(:owner, :login_type) == "email"
      [ :email ]
    else
      [ :mobile_number, :country_code ]
    end

    # 3. Pass the combined list to Devise
    devise_parameter_sanitizer.permit(:sign_in, keys: common_keys + extra_keys)
  end
end
