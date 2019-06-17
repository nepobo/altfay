class RanamePinsAndScheduleItemsTables < ActiveRecord::Migration[5.1]
  def change
    rename_table :pins, :user_pins
    rename_table :schedule_items, :user_schedule_items
  end
end
