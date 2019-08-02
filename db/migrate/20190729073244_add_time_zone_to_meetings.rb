class AddTimeZoneToMeetings < ActiveRecord::Migration[5.1]
  def change
    add_column :meetings, :time_zone, :string, default: "UTC"
    add_column :meetings, :public, :boolean
  end
end
