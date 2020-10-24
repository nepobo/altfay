class AddFileStorageLimitToTutorProfiles < ActiveRecord::Migration[5.1]
  def change
    add_column :tutor_profiles, :file_storage_limit, :float, default: 30
  end
end
