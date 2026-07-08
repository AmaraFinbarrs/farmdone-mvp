class Owner < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable, :recoverable,
         :rememberable, :validatable, :confirmable, :lockable,
         :trackable, :timeoutable, :omniauthable
  has_many :workers, dependent: :destroy
  has_many :farms, dependent: :destroy

  attr_accessor :login_type

  validates :mobile_number, uniqueness: true, allow_blank: true
  validates :email, uniqueness: true,
            format: { with: Devise.email_regexp, message: "is formatted incorrectly." }, allow_blank: true
  validates :date_of_birth, presence: true
  validates :firstname, :lastname, presence: true, 
            format: { with: AppConfig::TEXT_REGEXP, message: "can only contain letters, spaces, hyphens, or apostrophes" }
end
