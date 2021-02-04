module Course
  class Lection < ApplicationRecord
    belongs_to :section, class_name: 'Course::Section',
                         foreign_key: :course_section_id 
    belongs_to :content, polymorphic: true,
                         required: false  
    
    has_many :links, class_name: 'Course::LectionLink',
                     foreign_key: :course_lection_id,
                     dependent: :destroy
                     
    has_many :resources, class_name: 'Course::LectionResource',
                         foreign_key: :course_lection_id,
                         dependent: :destroy                 
                        
    validates :title, presence: true, length: { maximum: 80 }
    
    before_create :set_position
    
    scope :ordered, -> { order('position ASC') }                 
  
    private 
    
    def set_position
      p = section.lections.ordered.last&.position || 0
      self.position = p + 1 
    end
  end
end