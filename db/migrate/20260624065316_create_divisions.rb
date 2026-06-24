class CreateDivisions < ActiveRecord::Migration[8.1]
  def change
    create_table :divisions do |t|
      t.string :name
      t.boolean :default

      t.timestamps
    end
  end
end
