class AddOwnerToFarm < ActiveRecord::Migration[8.1]
  def change
    add_reference :farms, :owner, null: false, foreign_key: true
  end
end
