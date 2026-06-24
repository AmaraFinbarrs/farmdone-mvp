class Division < ApplicationRecord
  has_many :sub_divisions
  belongs_to :farm
end
