class Task < ApplicationRecord
  has_one :chat
  belongs_to :sub_division
  belongs_to :worker
end
