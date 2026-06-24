class AddFarmToDivision < ActiveRecord::Migration[8.1]
  def change
    add_reference :divisions, :farm, null: false, foreign_key: true
  end
end
