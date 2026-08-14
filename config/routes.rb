Rails.application.routes.draw do
  devise_for :owners, controllers: {
    confirmations: "owners/confirmations",
    passwords: "owners/passwords",
    registrations: "owners/registrations",
    sessions: "owners/sessions",
    unlocks: "owners/unlocks"
  }
  devise_for :workers

  devise_scope :owner do
    get "/c/:confirmation_token", to: "owners/confirmations#show", as: :sms_confirm
    get "/u/:unlock_token", to: "owners/unlocks#show", as: :sms_unlock
    get "/r/:reset_password_token", to: "owners/passwords#edit", as: :sms_reset_password
  end

  # For guests
  unauthenticated do
    root "pages#home"
  end

  # For authenticated owners
  authenticated :owner do
    root to: "owners_application#dashboard", as: :owner_root
  end

  # For authenticated workers
  authenticated :worker do
    root to: "workers_application#dashboard", as: :worker_root
  end

  get "pages/home", as: :home
  get "app", to: "pages#app", as: :app
  get "pre-book", to: "pages#pre_book", as: :pre_book
  get "terms-and-conditions", to: "pages#terms_and_conditions", as: :terms
  get "privacy-policy", to: "pages#privacy_policy", as: :privacy
  get "cookie-policy", to: "pages#cookie_policy", as: :cookie
  get "data-protection", to: "pages#data_protection", as: :data_protection

  get "workers_application/dashboard"
  get "owners_application/dashboard"

  get "/countries/:country_id/states", to: "application#states", as: :country_states, defaults: { format: "json" }

  # 2fa routes
  get "two_factor_authentication/show"
  get "two_factor_authentication/create"
  get "two_factor_authentication/resend"
end
