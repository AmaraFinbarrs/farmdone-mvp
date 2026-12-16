class ApplicationController < ActionController::Base
  # Changes to the importmap will invalidate the etag for HTML responses
  stale_when_importmap_changes

  def states
    # This reads the country code from the URL parameter (e.g., /countries/NG/states)
    options = helpers.state_options_for_select(params[:country_id])

    render json: options
  end

  private
end
