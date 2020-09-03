class AddCategoryIdToUserDocuments < ActiveRecord::Migration[5.1]
  def change
    add_column :user_documents, :document_category_id, :integer
    add_index :user_documents, :document_category_id
  end
end
