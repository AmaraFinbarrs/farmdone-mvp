class AddEmailToOwner < ActiveRecord::Migration[8.1]
  def change
    add_column :owners, :email, :string
  end
end
