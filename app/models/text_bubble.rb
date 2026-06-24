# app/models/text_bubble.rb
class TextBubble < ChatBubble
  validates :body, presence: true
end
