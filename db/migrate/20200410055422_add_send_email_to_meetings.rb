class AddSendEmailToMeetings < ActiveRecord::Migration[5.1]
  def change
    add_column :meetings, :send_email, :boolean, default: false
  end
end
