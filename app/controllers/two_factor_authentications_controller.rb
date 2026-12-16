class TwoFactorAuthenticationsController < ApplicationController
  before_action :find_otp_resource

  # GET /two_factor_authentication
  def show
    if @resource.direct_otp_expired?
      redirect_to_login_page("That code has expired. Please log in again.")
    end
  end

  # POST /two_factor_authentication
  def create
    # 1. Check if the code has timed out on the server clock
    if @resource.direct_otp_expired?
      redirect_to_login_page("That code has expired. Please log in again.")

    # 2. Check if the submitted code matches
    elsif @resource.direct_otp_valid?(params[:otp_attempt])
      # Clear the used OTP so it cannot be reused
      @resource.clear_direct_otp!

      # Complete sign in (e.g., Devise sign_in)
      sign_in(@resource)
      redirect_to root_path, notice: "Signed in successfully!"

    # 3. Handle incorrect code
    else
      flash.now[:alert] = "Invalid verification code. Please try again."
      render :show, status: :unprocessable_entity
    end
  end

  # POST /two_factor_authentication/resend
  def resend
    if @resource
      @resource.send_login_otp!
      redirect_to two_factor_authentication_path, notice: "A fresh OTP code has been sent."
    else
      redirect_to_login_page("Session expired. Please log in again.")
    end
  end

  private

  def find_otp_resource
    resource_id = session[:otp_resource_id]
    scope = session[:otp_resource_scope]

    unless resource_id && scope
      redirect_to_login_page("Session expired. Please log in again.")
      return
    end

    klass = scope.classify.constantize
    @resource = klass.find_by(id: resource_id)

    redirect_to_login_page("Account not found. Please try again.") unless @resource
  end

  def redirect_to_login_page(message)
    scope = session[:otp_resource_scope]

    # 1. Clear the 2FA-specific session data
    session.delete(:otp_resource_id)
    session.delete(:otp_resource_scope)

    if scope.present? && responding_to_scope_path?(scope)
      redirect_to send("new_#{scope}_session_path"), alert: message
    else
      redirect_back fallback_location: root_path, alert: "Forbidden Action"
    end
  end


  def responding_to_scope_path?(scope)
    respond_to?("new_#{scope}_session_path", true)
  end
end
