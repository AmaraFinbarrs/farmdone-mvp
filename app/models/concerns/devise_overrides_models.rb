# app/models/concerns/owners/devise_overrides_models.rb

module DeviseOverridesModels
  extend ActiveSupport::Concern

  # Include child modules here!
  include DeviseOverridesModels::Authenticatable
  include DeviseOverridesModels::Confirmable
  include DeviseOverridesModels::Lockable
  include DeviseOverridesModels::DatabaseAuthenticatable
  include DeviseOverridesModels::Recoverable
end
