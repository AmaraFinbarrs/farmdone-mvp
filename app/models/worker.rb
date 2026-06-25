class Worker < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable,
          authentication_keys: [ :login, :staff_id, :farm_id ]
  belongs_to :owner, dependent: :destroy
  belongs_to :farm, dependent: :destroy
end
