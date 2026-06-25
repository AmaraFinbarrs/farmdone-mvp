Rails.application.routes.draw do
  devise_for :owners
  devise_for :workers

  # For guests
  unauthenticated do
    root "pages#home"
  end

  # For authenticated owners
  authenticated :owner do
    root to: "owner_application#dashboard", as: :owner_root
  end

  # For authenticated workers
  authenticated :worker do
    root to: "worker_application#dashboard", as: :worker_root
  end

  get "pages/home"
  get "pages/app"
  get "pages/pre_book"
  get "pages/terms"
  get "pages/privacy"

  get "workers_application/dashboard"
  get "owners_application/dashboard"
end
