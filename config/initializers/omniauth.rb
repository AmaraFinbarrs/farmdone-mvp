# # config/initializers/omniauth.rb

Rails.application.config.middleware.use OmniAuth::Builder do
  provider :tiktok, ENV["TIKTOK_CLIENT_ID"], ENV["TIKTOK_CLIENT_SECRET"]
end
