# app/models/voice_note_bubble.rb
class VoiceNoteBubble < ChatBubble
  validates :duration, presence: true
end
