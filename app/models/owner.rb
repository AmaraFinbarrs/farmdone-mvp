class Owner < ApplicationRecord
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  # DEVISE MODULES
  devise :database_authenticatable, :registerable, :recoverable, :validatable,
  :trackable, :timeoutable, :omniauthable, :rememberable, :confirmable, :lockable

  # ASSOCIATIONS
  has_many :workers, dependent: :destroy
  has_many :farms, dependent: :destroy

  # VALIDATIONS
  include Owners::OwnerValidations

  # CALLBACKS
  # Normalize empty strings to nil so database UNIQUE constraints don't fail
  before_validation :nilify_blank_attributes

  # DEVISE RELATED METHOD
  include Owners::DeviseOverrides

  private

  def nilify_blank_attributes
    self.email = email.presence
    self.mobile_number = mobile_number.presence
  end
end
