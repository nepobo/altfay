class AddDiscardedAtToGroups < ActiveRecord::Migration[6.0]
  def change
    add_column :groups, :discarded_at, :datetime
    add_index :groups, :discarded_at
  end
end
