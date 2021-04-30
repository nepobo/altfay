class CreateSurveyTables < ActiveRecord::Migration[5.1]
  def change
    create_table :survey_entities do |t|
      t.string :user_id, null: false, index: true
      t.string :name
    end
    
    create_table :survey_questions do |t|
      t.integer :survey_id, null: false, index: true
      t.string :name
      t.integer :qtype, null: false, default: 0
      t.string :options, array: true
      t.boolean :required
      t.integer :position, default: 0
    end
    #add_index :survey_questions, :options, using: 'gin'
    
    create_table :survey_answers do |t|
      t.integer :survey_id, null: false, index: true
      t.integer :question_id, null: false, index: true
      t.integer :user_id, null: false, index: true
      t.string :data
    end 
  end
end
