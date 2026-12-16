class WorkersApplicationController < ApplicationController
  before_action :authenticate_worker!
  def dashboard
  end
end
