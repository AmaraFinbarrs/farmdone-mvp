class Owner < ApplicationRecord
  has_many :workers, dependent: :destroy
end
