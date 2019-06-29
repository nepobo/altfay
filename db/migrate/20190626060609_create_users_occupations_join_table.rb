class CreateUsersOccupationsJoinTable < ActiveRecord::Migration[5.1]
  def change
    create_join_table :users, :occupations
  end
end
