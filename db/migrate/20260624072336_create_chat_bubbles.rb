class CreateChatBubbles < ActiveRecord::Migration[8.1]
  def change
    create_table :chat_bubbles do |t|
      t.references :chat, null: false, foreign_key: true
      t.string :type, null: false # For STI (Single Table Inheritance)
      t.text :body # For plain standalone text
      t.text :caption # For plain supporting text of videos and photos
      t.string :file_url # For voice notes, videos, photos
      t.integer :duration # for voice notes/videos

      t.timestamps
    end
  end
end
