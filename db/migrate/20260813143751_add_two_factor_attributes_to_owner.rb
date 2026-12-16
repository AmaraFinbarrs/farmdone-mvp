class AddTwoFactorAttributesToOwner < ActiveRecord::Migration[8.1]
  def change
    add_column :owners, :direct_otp, :string
    add_column :owners, :direct_otp_sent_at, :datetime
    add_column :owners, :otp_required_for_login, :boolean, default: false
  end
end
