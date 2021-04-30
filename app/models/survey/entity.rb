module Survey
  class Entity < ApplicationRecord    
    belongs_to :user
    
    has_many :questions, class_name: 'Survey::Question', 
                         foreign_key: :survey_id,
                         dependent: :destroy
                         
    has_many :answers, class_name: 'Survey::Answer', 
                       foreign_key: :survey_id                 
    
    validates :name, presence: true
    
    scope :with_name, 
     -> (query) { where("lower(name) LIKE ?", "%#{query.try(:downcase)}%") }
    
    scope :ordered, -> { order(:name) }
  end  
end    