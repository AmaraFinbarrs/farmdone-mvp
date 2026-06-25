class Farm < ApplicationRecord
  has_many :addresses, as: :addressable, dependent: :destroy
  has_many :divisions, dependent: :destroy
  has_many :workers, dependent: :destroy
  belongs_to :owner, dependent: :destroy
end
