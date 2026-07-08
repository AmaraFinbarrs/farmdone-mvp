# config/initializers/app_config.rb

module AppConfig
  # Custom regex for names/text validation
  TEXT_REGEXP = /\A[a-zA-Z]+(?:['-.\s][a-zA-Z]+)*\z/
  
  # You can store other global app configurations here too!
  # SUPPORT_EMAIL = "support@example.com"
end