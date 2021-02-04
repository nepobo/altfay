module Course
  class Section < ApplicationRecord
    belongs_to :course, class_name: 'Course::Entity',
                        foreign_key: :course_id 
    
    has_many :lections, class_name: 'Course::Lection',
                        foreign_key: :course_section_id,
                        dependent: :destroy
                        
    validates :title, presence: true, length: { maximum: 80 }
    validates :description, length: { maximum: 200 }
    
    scope :ordered, -> { order('position DESC') }                 
  end
end 