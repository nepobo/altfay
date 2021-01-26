class CreateCourseEntities < ActiveRecord::Migration[5.1]
  def change
    create_table :course_entities do |t|
      t.integer :user_id, null: false, index: true
      t.integer :course_category_id, null: false, index: true
      t.string :title, limit: 60, null: false
      t.string :sub_title, limit: 120
      t.text :description
      t.boolean :published, default: false
      t.timestamps
    end
    
    create_table :course_prices do |t|
      t.integer :course_id, null: false, index: true
      t.decimal :amount, precision: 10, scale: 2
      t.string  :currency, limit: 10
      t.timestamps
    end
    
    create_table :course_categories do |t|
      #t.string :name, null: false
      t.integer :position, default: 0
      t.string :slug, index: true
      t.timestamps
    end
    
    reversible do |dir|
      dir.up do
        Course::Category.create_translation_table! name: :string
      end

      dir.down do
        Course::Category.drop_translation_table!
      end
    end  
    
    create_table :course_sections do |t|
      t.integer :course_id, null: false, index: true
      t.string :title, limit: 80, null: false
      t.text :description, limit: 200
      t.integer :position, default: 0
      t.timestamps
    end
    
    create_table :course_lections do |t|
      t.integer :course_section_id, null: false, index: true
      t.string :title, limit: 80, null: false
      t.text :description
      t.integer :content_id, null: false
      t.string :content_type, null: false
      t.integer :position, default: 0
      t.timestamps
    end
    add_index :course_lections, [:content_id, :content_type]
    
    create_table :course_lection_links do |t|
      t.integer :course_lection_id, null: false, index: true
      t.string :name, null: false
      t.string :url, null: false
      t.timestamps
    end
    
    create_table :course_lection_resources do |t|
      t.integer :course_lection_id, null: false, index: true
      t.integer :content_id, null: false
      t.string :content_type, null: false
      t.timestamps
    end
    add_index :course_lection_resources, [:content_id, :content_type]
  end
end
