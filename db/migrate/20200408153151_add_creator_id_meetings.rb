class AddCreatorIdMeetings < ActiveRecord::Migration[5.1]
  def change
    add_column :meetings, :creator_id, :integer
  end
end
