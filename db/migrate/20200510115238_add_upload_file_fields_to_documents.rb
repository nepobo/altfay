class AddUploadFileFieldsToDocuments < ActiveRecord::Migration[5.1]
  def change
    add_column :user_documents, :file_orig_name, :string
    add_column :user_documents, :file_url, :string
    add_column :user_documents, :file_size, :integer
    add_column :user_documents, :file_type, :string, limit: 32
    add_column :user_documents, :file_uid, :string
    add_column :user_documents, :status, :string
  end
end
