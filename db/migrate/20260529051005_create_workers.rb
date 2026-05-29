class CreateWorkers < ActiveRecord::Migration[8.1]
  def change
    create_table :workers do |t|
      t.string :firstname
      t.string :lastname
      t.string :middlename
      t.string :mobile_number

      t.timestamps
    end
  end
end
