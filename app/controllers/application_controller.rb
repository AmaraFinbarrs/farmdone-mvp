class ApplicationController < ActionController::Base
  # Changes to the importmap will invalidate the etag for HTML responses
  stale_when_importmap_changes

  before_action :configure_permitted_parameters, if: :devise_controller?

  def states
    puts helpers.state_options_for_select(params[:country_id]).present?
    puts "ANSWER"
    puts " "
    puts " "
    puts " "
    # This reads the country code from the URL parameter (e.g., /countries/NG/states)
    options = helpers.state_options_for_select(params[:country_id])

    render json: options
  end

  private

  def configure_permitted_parameters
    # 1. Permitted on login form
    devise_parameter_sanitizer.permit(:sign_in, keys: [ :email, :mobile_number, :login_type ])

    # 2. Permitted on registration form (so Rails saves them to the DB)
    devise_parameter_sanitizer.permit(
      :sign_up, keys: [
        :firstname, :lastname, :middlename,
        :email, :mobile_number, :date_of_birth,
        :login_type, :country, :state
      ]
    )
  end
end
