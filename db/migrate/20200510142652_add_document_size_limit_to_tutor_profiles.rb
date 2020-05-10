class AddDocumentSizeLimitToTutorProfiles < ActiveRecord::Migration[5.1]
  def change
    add_column :tutor_profiles, :document_size_limit, :float, default: 0.2
  end
end
