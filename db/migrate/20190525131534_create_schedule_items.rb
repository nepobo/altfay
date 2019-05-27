class CreateScheduleItems < ActiveRecord::Migration[5.0]
  def change
    create_table :schedule_items do |t|
      t.integer :user_id
      t.datetime :start_time
      t.datetime :end_time
      
      t.timestamps
    end
  end
end
