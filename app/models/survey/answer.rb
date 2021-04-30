module Survey
  class Answer < ApplicationRecord
    belongs_to :question, class_name: 'Survey::Question', 
                          foreign_key: :question_id
                          
    belongs_to :user                    
    
    validates :data, presence: true
    
    scope :by_user, -> (user) { where(user_id: user.id) }
  end  
end    