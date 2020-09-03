# frozen_string_literal: true

class AddLanguageToUser < ActiveRecord::Migration[5.0]
  def change
    add_column :users, :language, :string, default: 'default'
  end
end
