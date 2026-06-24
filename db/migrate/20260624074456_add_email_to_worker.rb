class AddEmailToWorker < ActiveRecord::Migration[8.1]
  def change
    add_column :workers, :email, :string
  end
end
