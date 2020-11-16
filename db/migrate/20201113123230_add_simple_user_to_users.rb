class AddSimpleUserToUsers < ActiveRecord::Migration[5.1]
  def change
    add_column :users, :simple_user, :boolean, default: false
  end
end
