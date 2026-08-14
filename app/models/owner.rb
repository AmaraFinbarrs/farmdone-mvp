class Owner < ApplicationRecord
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  # DEVISE MODULES
  devise :database_authenticatable, :registerable, :recoverable, :validatable,
        :trackable, :timeoutable, :rememberable, :confirmable, :lockable

  # ASSOCIATIONS
  has_many :workers, dependent: :destroy
  has_many :farms, dependent: :destroy

  # VALIDATIONS
  include Owners::OwnerValidations

  # CALLBACKS
  # Normalize empty strings to nil so database UNIQUE constraints don't fail
  before_validation :nilify_blank_attributes

  # DEVISE METHOD
  include DeviseOverridesModels

  # 2FA METHODS
  include TwoFactorAuthentication

  private

  def nilify_blank_attributes
    self.email = email.presence
    self.mobile_number = mobile_number.presence
    self.country_code = country_code.presence
  end
end
