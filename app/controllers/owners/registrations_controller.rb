# frozen_string_literal: true

class Owners::RegistrationsController < Devise::RegistrationsController
  before_action :configure_sign_up_params, only: [ :create ]
  # before_action :configure_account_update_params, only: [:update]

  # GET /resource/sign_up
  def new
    super
  end

  # POST /resource
  def create
    build_resource(sign_up_params)

    resource.save
    if resource.persisted?
      if resource.active_for_authentication?
        set_flash_message! :notice, :signed_up
        sign_up(resource_name, resource)
        respond_with resource, location: after_sign_up_path_for(resource)
      else
        handle_inactive_flash_messages
        expire_data_after_sign_in!
        respond_with resource, location: after_inactive_sign_up_path_for(resource)
      end
    else
      clean_up_passwords resource
      set_minimum_password_length
      respond_with resource
    end
  end

  # GET /resource/edit
  # def edit
  #   super
  # end

  # PUT /resource
  # def update
  #   super
  # end

  # DELETE /resource
  # def destroy
  #   super
  # end

  # GET /resource/cancel
  # Forces the session data which is usually expired after sign
  # in to be expired now. This is useful if the user wants to
  # cancel oauth signing in/up in the middle of the process,
  # removing all OAuth session data.
  # def cancel
  #   super
  # end

  # protected

  # If you have extra params to permit, append them to the sanitizer.
  def configure_sign_up_params
    if params.dig(:owner, :login_type) == "email"
      devise_parameter_sanitizer.permit(:sign_up, keys: [
        :email, :firstname, :middlename, :lastname,
        :date_of_birth, :country, :state, :login_type,
        :password, :password_confirmation
      ])
    else
      devise_parameter_sanitizer.permit(:sign_up, keys: [
        :mobile_number, :firstname, :middlename, :lastname, :country_code,
        :date_of_birth, :country, :state, :login_type,
        :password, :password_confirmation
      ])
    end
  end

  # If you have extra params to permit, append them to the sanitizer.
  # def configure_account_update_params
  #   devise_parameter_sanitizer.permit(:account_update, keys: [:attribute])
  # end

  # The path used after sign up.
  # def after_sign_up_path_for(resource)
  #   super(resource)
  # end

  # The path used after sign up for inactive accounts.
  # def after_inactive_sign_up_path_for(resource)
  #   super(resource)
  # end
  #
  private

  def handle_inactive_flash_messages
    if resource.inactive_message == :unconfirmed
      handle_unconfirmed_flash_message
    else
      set_flash_message! :notice, :"signed_up_but_#{resource.inactive_message}"
    end
  end

  def handle_unconfirmed_flash_message
    if resource.login_type == "email"
      set_flash_message! :notice, :"signed_up_with_email_but_#{resource.inactive_message}"
    else
      set_flash_message! :notice, :"signed_up_with_mobile_number_but_#{resource.inactive_message}"
    end
  end
end
