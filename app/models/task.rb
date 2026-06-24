class Task < ApplicationRecord
  belongs_to :sub_division
  belongs_to :worker
end
