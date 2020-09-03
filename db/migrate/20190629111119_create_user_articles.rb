class CreateUserArticles < ActiveRecord::Migration[5.1]
  def change
    create_table :user_articles do |t|
      t.string :user_id
      t.string :title
      t.string :sub_title
      t.text :content
      t.boolean :published, default: false
      t.datetime :published_at
      t.string  :hero_image
      t.string :slug
      t.text :teaser

      t.timestamps
    end
  end
end
