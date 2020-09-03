class RemoveDocumentsFileTypeLengthLimit < ActiveRecord::Migration[5.1]
  def change
    change_column :user_documents, :file_type, :string, limit: 255
  end
end
