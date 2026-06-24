class Chat < ApplicationRecord
  has_many :chat_bubbles, dependent: :destroy
  belongs_to :task
end
