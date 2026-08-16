class Owner < ApplicationRecord
  # DEVISE MODULES
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable, :recoverable, :validatable,
        :trackable, :timeoutable, :rememberable, :confirmable, :lockable

  # ENCRYPTED ATTRIBUTES
  encrypts :direct_otp

  # ASSOCIATIONS
  has_many :workers, dependent: :destroy
  has_many :farms, dependent: :destroy

  # CALLBACKS
  # Normalize empty strings to nil so database UNIQUE constraints don't fail
  before_validation :nilify_blank_attributes

  # CONCERNS
  # Devise concerns
  include DeviseOverridesModels
  # 2fa concerns
  include TwoFactorAuthentication
  # Validation concerns
  include Owners::OwnerValidations

  private

  def nilify_blank_attributes
    self.email = email.presence
    self.mobile_number = mobile_number.presence
    self.country_code = country_code.presence
  end
end
