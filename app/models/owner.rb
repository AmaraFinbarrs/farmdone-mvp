class Owner < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable, :recoverable,
         :rememberable, :validatable, :confirmable, :lockable,
         :trackable, :timeoutable, :omniauthable
  has_many :workers, dependent: :destroy
  has_many :farms, dependent: :destroy

  attr_accessor :login_type
end
