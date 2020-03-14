class CreateTutorProfiles < ActiveRecord::Migration[5.1]
  def change
    create_table :tutor_profiles do |t|
      t.integer :user_id
      t.float :video_size_limit, default: 1.8
      t.timestamps
    end
    add_index :tutor_profiles, :user_id
  end
end
