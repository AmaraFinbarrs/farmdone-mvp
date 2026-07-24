class Owner < ApplicationRecord
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  # DEVISE MODULES
  devise :database_authenticatable, :registerable, :recoverable, :validatable,
    :trackable, :timeoutable, :omniauthable, :rememberable, :confirmable, :lockable

  # ASSOCIATIONS
  has_many :workers, dependent: :destroy
  has_many :farms, dependent: :destroy

  # VALIDATIONS
  # 1. Name validations
  validates :firstname, :lastname, presence: true,
    format: { with: AppConfig::TEXT_REGEXP, message: "is invalid" }

  validates :middlename, allow_blank: true,
    format: { with: AppConfig::TEXT_REGEXP, message: "is invalid" }

  # 2. Credentials Validations
  validates :email, :mobile_number, uniqueness: true, allow_blank: true

  validates :mobile_number, allow_blank: true,
    format: { with: AppConfig::SAFE_PHONE_REGEX, message: "is invalid" }

  validates :email, allow_blank: true,
    format: { with: Devise.email_regexp, message: "is invalid" }

  # 3. Login Type validations
  validates :login_type, presence: true
  validates :login_type, inclusion: {
    in: %w[email mobile_number],
    message: "Please choose a valid sign-in method."
  }, allow_blank: true

  # Dependent Conditional Presence validations
  validates :email, presence: true, if: -> { login_type == "email" }
  validates :mobile_number, presence: true, if: -> { login_type == "mobile_number" }
  validates :country_code, presence: true, inclusion: {
    in: ->(_record) { ISO3166::Country.all.map(&:country_code).compact.uniq },
    message: "is not a valid country calling code"
  }, if: -> { login_type == "mobile_number" }

  # Enforce validation only when a password is being set or changed
  validates :password, presence: true, format: { with: AppConfig::PASSWORD_FORMAT,
    message: "must include at least one uppercase letter, one lowercase letter, one number, and one special character"
  }, if: -> { password_required? }

  # 4. Date of Birth validation
  validates :date_of_birth, presence: true

  # a. Check minimum age (16 years old)
  validates :date_of_birth, comparison: {
    less_than_or_equal_to: -> { 16.years.ago.to_date },
    message: "must be at least 16 years old"
  }

  # b. Check maximum age (Sanity check: e.g. 150 years old)
  validates :date_of_birth, comparison: {
    greater_than_or_equal_to: -> { 150.years.ago.to_date },
    message: "must be a realistic date of birth"
  }

  # 5. Location validations
  validates :country, presence: true, inclusion: {
    in: -> { ISO3166::Country.codes },
    message: "is not valid"
  }
  # a. Validate presence of state ONLY if country is present
  validates :state, presence: true, if: :country?

  # b. Custom validation to ensure state belongs to the selected country
  validate :validate_state_code_belongs_to_country, if: -> { country.present? && state.present? }

  # CALLBACKS
  # Normalize empty strings to nil so database UNIQUE constraints don't fail
  before_validation :nilify_blank_email, :nilify_blank_mobile_number

  private

  def email_required?
    false
  end

  def self.find_for_database_authentication(warden_conditions)
    # 1. Duplicate the parameters Devise received from the form
    conditions = warden_conditions.dup

    # 2. Extract our custom parameters so they don't interfere with standard Devise lookups
    login_type    = conditions.delete(:login_type)
    mobile_number = conditions.delete(:mobile_number)
    email         = conditions.delete(:email)

    # 3. Authenticate based on what the toggle/checkbox says
    if login_type == "mobile_number"
      # If the toggle is set to phone, look up the user ONLY by their mobile number
      where(conditions).find_by(mobile_number: mobile_number&.strip)
    else
      # Default: Look up the user by their email (case-insensitive)
      where(conditions).where("lower(email) = ?", email&.strip&.downcase).first
    end
  end

  # Don't break Devise's internal password checks on standard logins
  def password_required?
    new_record? || password.present? || password_confirmation.present?
  end

  def validate_state_code_belongs_to_country
    c = ISO3166::Country.new(country)
    return unless c

    # `c.subdivisions.keys` returns an array of state codes: ["CA", "NY", "TX"...]
    valid_state_codes = c.subdivisions.keys

    # Check case-insensitively or enforce upper case (e.g. "CA")
    unless valid_state_codes.include?(state.upcase)
      errors.add(:state, "is not valid")
    end
  end

  def nilify_blank_email
    self.email = nil if email.blank?
  end

  def nilify_blank_mobile_number
    self.mobile_number = nil if mobile_number.blank?
  end
end
