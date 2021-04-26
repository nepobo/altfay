module Survey
  class Entity < ApplicationRecord    
    belongs_to :user
    
    has_many :questions, class_name: 'Survey::Question', 
                         foreign_key: :survey_id,
                         dependent: :destroy
    
    validates :name, presence: true
    
    scope :with_name, 
     -> (query) { where("lower(name) LIKE ?", "%#{query.try(:downcase)}%") }
    
    scope :ordered, -> { order(:name) }
  end  
end    