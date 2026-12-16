# app/models/video_bubble.rb
class VideoBubble < ChatBubble
  validates :file_url, presence: true
end
