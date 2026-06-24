class CreateSubDivisions < ActiveRecord::Migration[8.1]
  def change
    create_table :sub_divisions do |t|
      t.string :name
      t.boolean :default
      t.integer :quantity
      t.references :division, null: false, foreign_key: true

      t.timestamps
    end
  end
end
