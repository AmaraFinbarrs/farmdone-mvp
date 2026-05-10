class CreateFarmers < ActiveRecord::Migration[8.1]
  def change
    create_table :farmers do |t|
      t.string :firstname
      t.string :middlename
      t.string :lastname
      t.date :date_of_birth
      t.string :profile_photo_url
      t.string :mobile_number

      t.timestamps
    end
  end
end
