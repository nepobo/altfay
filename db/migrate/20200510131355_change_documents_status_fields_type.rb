class ChangeDocumentsStatusFieldsType < ActiveRecord::Migration[5.1]
  def change
    execute "ALTER TABLE user_documents ALTER COLUMN status TYPE integer USING (status::integer);"
  end
end
