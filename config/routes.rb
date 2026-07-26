Rails.application.routes.draw do
  devise_for :owners, controllers: {
    confirmations: "owners/confirmations",
    omniauth_callbacks: "owners/omniauth_callbacks",
    passwords: "owners/passwords",
    registrations: "owners/registrations",
    sessions: "owners/sessions",
    unlocks: "owners/unlocks"
  }
  devise_for :workers

  devise_scope :owner do
    get "/c/:confirmation_token", to: "owners/confirmations#show", as: :sms_confirm
  end

  # For guests
  unauthenticated do
    root "pages#home"
  end

  # For authenticated owners
  authenticated :owner do
    root to: "owner_application#dashboard", as: :owner_rooout
  end

  # For authenticated workers
  authenticated :worker do
    root to: "worker_application#dashboard", as: :worker_root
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
  # get "/c/:confirmation_token", to: "owners/confirmations#show", as: :sms_confirm
end
