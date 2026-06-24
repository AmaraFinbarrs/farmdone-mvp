class CreateFarms < ActiveRecord::Migration[8.1]
  def change
    create_table :farms do |t|
      t.string :name
      t.text :about

      t.timestamps
    end
  end
end
