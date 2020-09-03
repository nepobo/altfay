class AddAdditionalFieldsToMeetings < ActiveRecord::Migration[5.1]
  def change
    add_column :meetings, :bbb_id, :string
    add_column :meetings, :sessions, :integer, default: 0
    add_column :meetings, :last_session, :datetime
    add_column :meetings, :settings, :string, default: "{ }"
    add_column :meetings, :moderator_pw, :string
    add_column :meetings, :attendee_pw, :string
    
    add_index :meetings, :bbb_id
    add_index :meetings, :name
  end
end
