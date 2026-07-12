# config/initializers/app_config.rb

module AppConfig
  # Custom regex for names/text validation
  TEXT_REGEXP = /\A\p{L}[\p{L}\s\-'\.]*\z/

  # This regex ensures that if a '+' exists, it MUST be the very first character (\A\+?).
  # The rest of the number can only contain digits, spaces, hyphens, or parentheses.
  SAFE_PHONE_REGEX = /\A\+?[0-9\s\-\(\)]+\z/

  PASSWORD_FORMAT = /\A(?=.*[A-Z])(?=.*[a-z])(?=.*\d)(?=.*[^A-Za-z0-9]).{8,}\z/

  # You can store other global app configurations here too!
  # SUPPORT_EMAIL = "support@example.com"
end
