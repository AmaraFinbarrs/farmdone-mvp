# frozen_string_literal: true

class Owners::ConfirmationsController < Devise::ConfirmationsController
  include DeviseOverridesControllers
  # GET /resource/confirmation/new
  # def new
  #   super
  # end

  # POST /resource/confirmation
  # def create
  #   super
  # end

  # GET /resource/confirmation?confirmation_token=abcdef
  def show
    self.resource = resource_class.confirm_by_token(params[:confirmation_token])

    if resource.errors.empty?
      handle_show_flash_message
      respond_with_navigational(resource) { redirect_to after_confirmation_path_for(resource_name, resource) }
    else
      # TODO: use `error_status` when the default changes to `:unprocessable_entity` / `:unprocessable_content`.
      respond_with_navigational(resource.errors, status: :unprocessable_entity) { render :new }
    end
  end

  # protected

  # The path used after resending confirmation instructions.
  # def after_resending_confirmation_instructions_path_for(resource_name)
  #   super(resource_name)
  # end

  # The path used after confirmation.
  # def after_confirmation_path_for(resource_name, resource)
  #   super(resource_name, resource)
  # end
  #

  private

  def handle_show_flash_message
    if resource.login_type == "email"
      set_flash_message!(:notice, :confirmed_email)
    else
      set_flash_message!(:notice, :confirmed_mobile_number)
    end
  end
end
