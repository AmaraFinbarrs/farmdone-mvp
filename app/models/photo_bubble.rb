# app/models/photo_bubble.rb
class PhotoBubble < ChatBubble
  validates :file_url, presence: true
end
