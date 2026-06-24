class Farm < ApplicationRecord
  has_many :addresses, as: :addressable, dependent: :destroy
  has_many :divisions, dependent: :destroy
end
