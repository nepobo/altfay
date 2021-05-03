module Survey
  class Entity < ApplicationRecord    
    belongs_to :user
    belongs_to :course, class_name: 'Course::Entity',
                        foreign_key: :course_id
    
    has_many :questions, class_name: 'Survey::Question', 
                         foreign_key: :survey_id,
                         dependent: :destroy
                         
    has_many :answers, class_name: 'Survey::Answer', 
                       foreign_key: :survey_id
                       
    has_one  :course_lection,
             as: :content,
             class_name: 'Course::Lection'                             
    
    validates :name, presence: true
    
    scope :with_name, 
     -> (query) { where("lower(name) LIKE ?", "%#{query.try(:downcase)}%") }
    
    scope :ordered, -> { order(:name) }
  end  
end    