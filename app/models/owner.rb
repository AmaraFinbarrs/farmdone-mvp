class Owner < ApplicationRecord
       # Include default devise modules. Others available are:
       # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
       devise :database_authenticatable, :registerable, :recoverable,
              :rememberable, :validatable, :confirmable, :lockable,
              :trackable, :timeoutable, :omniauthable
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
       validate :at_least_one_identifier

       private

       def at_least_one_identifier
         if email.blank? && mobile_number.blank?
           errors.add(:base, "You must provide either a mobile number or an email address.")
         end
       end
end
