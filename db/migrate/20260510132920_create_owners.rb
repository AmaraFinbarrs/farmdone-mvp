class CreateOwners < ActiveRecord::Migration[8.1]
  def change
    create_table :owners do |t|
      t.string :firstname, null: false, default: ""
      t.string :middlename, null: false, default: ""
      t.string :lastname, null: false, default: ""
      t.string :country, null: false, default: ""
      t.string :state, null: false, default: ""
      t.date :date_of_birth
      t.string :profile_photo_url, null: false, default: ""

      t.timestamps
    end
  end
end
