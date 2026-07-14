class Task < ApplicationRecord
  has_one :chat
  has_many :tags
  belongs_to :sub_division
  belongs_to :worker
end
