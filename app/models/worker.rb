class Worker < ApplicationRecord
  belong_to :owner, dependent: :destroy
end
