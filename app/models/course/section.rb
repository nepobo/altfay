module Course
  class Section < ApplicationRecord
    belongs_to :course, class_name: 'Course::Entity',
                        foreign_key: :course_id 
    
    has_many :lections, -> { ordered },
                        class_name: 'Course::Lection',
                        foreign_key: :course_section_id,
                        dependent: :destroy
                        
    validates :title, presence: true, length: { maximum: 80 }
    validates :description, length: { maximum: 200 }
    
    before_create :set_position
    
    scope :ordered, -> { order('position ASC') }                 
  
    private 
    
    def set_position
      p = course.sections.ordered.last&.position || 0
      self.position = p + 1 
    end
  end
end 