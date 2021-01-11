class AddMeetingIdToHomework < ActiveRecord::Migration[5.1]
  def change
    add_column :user_homeworks, :meeting_id, :integer
  end
end
