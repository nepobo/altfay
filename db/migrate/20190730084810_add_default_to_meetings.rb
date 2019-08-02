class AddDefaultToMeetings < ActiveRecord::Migration[5.1]
  def change
    add_column :meetings, :default, :boolean
  end
end
