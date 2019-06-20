class AddPhoneE164ToUsers < ActiveRecord::Migration[5.1]
  def change
    add_column :users, :phone_e164, :string
  end
end
