class AddTimeStampsToUserVideoTimeStamps < ActiveRecord::Migration[5.1]
  def change
    remove_column :user_video_time_stamps, :time_from
    remove_column :user_video_time_stamps, :time_to
    add_column :user_video_time_stamps, :time_from_min, :integer, default: 0
    add_column :user_video_time_stamps, :time_from_sec, :integer, default: 0
    add_column :user_video_time_stamps, :time_to_min, :integer, default: 0
    add_column :user_video_time_stamps, :time_to_sec, :integer, default: 0
  end
end
