class AddDescriptionToUserDocuments < ActiveRecord::Migration[5.1]
  def change
    add_column :user_documents, :description, :text, limit: 500
  end
end
