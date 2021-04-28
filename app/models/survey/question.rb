module Survey
  class Question < ApplicationRecord
    SHORT_ANSWER = 0
    OPTIONS_PICK_ONE = 1
    OPTIONS_PICK_MANY = 2
        
    enum qtype: { short_answer: SHORT_ANSWER, 
                  options_pick_one: OPTIONS_PICK_ONE,
                  options_pick_many: OPTIONS_PICK_MANY }
    
    belongs_to :survey, class_name: 'Survey::Entity', 
                        foreign_key: :survey_id
    
    has_many :answers, class_name: 'Survey::Answer', 
                       foreign_key: :question_id,
                       dependent: :destroy
                       
    before_create :set_position                   
    
    validates :name, presence: true
    
    scope :with_name, 
     -> (query) { where("lower(name) LIKE ?", "%#{query.try(:downcase)}%") }
    
    scope :ordered, -> { order(:position, :name) }
    
    private 
    
    def set_position
      p = survey.questions.ordered.last&.position || 0
      self.position = p + 1 
    end
  end  
end    