class RemoveLastSessionFromMeetings < ActiveRecord::Migration[6.0]
  def change
    remove_column :meetings, :last_session
  end
end
