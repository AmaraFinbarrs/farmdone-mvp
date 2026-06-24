class AddOwnerToWorker < ActiveRecord::Migration[8.1]
  def change
    add_reference :workers, :owner, null: false, foreign_key: true
  end
end
