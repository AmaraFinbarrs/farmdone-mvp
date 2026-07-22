class Owner < ApplicationRecord
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  # Include default devise modules. Others available are:
  devise :database_authenticatable, :registerable, :recoverable, :validatable,
    :trackable, :timeoutable, :omniauthable, :rememberable, :confirmable, :lockable
  has_many :workers, dependent: :destroy
  has_many :farms, dependent: :destroy

  # Name validations
  validates :firstname, :lastname, presence: true,
    format: { with: AppConfig::TEXT_REGEXP, message: "is invalid" }

  validates :middlename, allow_blank: true,
    format: { with: AppConfig::TEXT_REGEXP, message: "is invalid" }

  # Uniqueness validations (Crucial to allow blank here)
  validates :email, :mobile_number, uniqueness: true, allow_blank: true

  # Format validations
  validates :mobile_number, allow_blank: true,
    format: { with: AppConfig::SAFE_PHONE_REGEX, message: "is invalid" }

  validates :email, allow_blank: true,
    format: { with: Devise.email_regexp, message: "is invalid" }

  # Date of Birth validation
  validates :date_of_birth, presence: true

  # a. Check minimum age (16 years old)
  validates :date_of_birth, comparison: {
    less_than_or_equal_to: -> { 16.years.ago.to_date },
    message: "must be at least 16 years old"
  }

  # b. Check maximum age (Sanity check: e.g. 100 years old)
  validates :date_of_birth, comparison: {
    greater_than_or_equal_to: -> { 150.years.ago.to_date },
    message: "must be a realistic date of birth"
  }

  # Login Type validations
  validates :login_type, presence: true
  validates :login_type, inclusion: {
    in: %w[email mobile_number],
    message: "Please choose a valid sign-in method."
  }, allow_blank: true

  # Dependent Conditional Presence validations
  validates :email, presence: { message: "is required when Email is selected." }, if: -> { login_type == "email" }
  validates :mobile_number, presence: { message: "is required when Phone Number is selected." }, if: -> { login_type == "mobile_number" }

  # Enforce validation only when a password is being set or changed
  validates :password, presence: true, format: { with: AppConfig::PASSWORD_FORMAT,
    message: "must include at least one uppercase letter, one lowercase letter, one number, and one special character"
  }

  # Location validations
  validates :country, :state, presence: true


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
end
