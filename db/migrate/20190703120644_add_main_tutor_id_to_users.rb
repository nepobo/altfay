class AddMainTutorIdToUsers < ActiveRecord::Migration[5.1]
  def change
    add_column :users, :main_tutor_id, :integer
  end
end
