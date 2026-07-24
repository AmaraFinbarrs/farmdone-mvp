class CreateOwners < ActiveRecord::Migration[8.1]
  def change
    create_table :owners do |t|
      t.string :firstname
      t.string :middlename
      t.string :lastname
      t.string :country
      t.string :state
      t.date :date_of_birth
      t.string :profile_photo_url

      t.timestamps
    end
  end
end
