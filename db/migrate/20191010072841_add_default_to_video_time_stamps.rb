class AddDefaultToVideoTimeStamps < ActiveRecord::Migration[5.1]
  def change
    add_column :user_video_time_stamps, :default, :boolean, default: false
  end
end
