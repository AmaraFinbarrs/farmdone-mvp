class Owner < ApplicationRecord
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  # Include default devise modules. Others available are:
  devise :database_authenticatable, :registerable, :recoverable, :validatable,
    :trackable, :timeoutable, :omniauthable, :rememberable, :confirmable, :lockable
  has_many :workers, dependent: :destroy
  has_many :farms, dependent: :destroy

  attr_accessor :login_type

  validates :firstname, :lastname, presence: true,
    format: { with: AppConfig::TEXT_REGEXP, message: "can only contain letters, spaces, hyphens, or apostrophes" }
  validates :middlename, format: { with: AppConfig::TEXT_REGEXP, message: "can only contain letters, spaces, hyphens, or apostrophes" }, allow_blank: true
  validates :mobile_number, uniqueness: true, allow_blank: true,
    format: { with: AppConfig::SAFE_PHONE_REGEX, message: "is invalid" }
  validates :email, uniqueness: true,
    format: { with: Devise.email_regexp, message: "can only contain numbers and standard symbols (+ as the start, -, parenthesis)" }, allow_blank: true
  validates :date_of_birth, presence: true,
    comparison: { less_than_or_equal_to: 16.years.ago.to_date, message: "must be at least 16 years old" }
  validates :login_type, presence: { message: "You need to select either Email or Phone Number as a way to sign in." }
  validates :login_type, inclusion: {
    in: %w[email phone_number],
    message: "is invalid. Please choose a valid sign-in method."
  }
  validate :at_least_one_identifier

  private

  def at_least_one_identifier
    if email.blank? && mobile_number.blank?
       errors.add(:base, "You must provide either a mobile number or an email address.")
    end
  end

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
    if login_type == "phone" || login_type == "mobile_number"
      # If the toggle is set to phone, look up the user ONLY by their mobile number
      where(conditions).find_by(mobile_number: mobile_number&.strip)
    else
      # Default: Look up the user by their email (case-insensitive)
      where(conditions).where("lower(email) = ?", email&.strip&.downcase).first
    end
  end
end
