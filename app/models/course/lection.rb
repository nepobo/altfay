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
    
    has_many :trackers, class_name: 'Course::LectionTracker',
                         foreign_key: :lection_id,
                         dependent: :destroy                      
                        
    validates :title, presence: true, length: { maximum: 80 }
    
    before_create :set_position
    before_destroy :destroy_content
    
    scope :ordered, -> { includes(:section).
                         order('course_sections.position ASC, 
                                course_lections.position ASC') }
        
    def add_resources(file_ids:)
      return false if file_ids.blank?
      
      files = Storage::File.find file_ids
      
      ActiveRecord::Base.transaction do 
        files.each do |file|
          resources.create!(content_id: file.id, content_type: file.class.name)
        end
      end    
    end
    
    def video?
      content.present? && 
      content.class.name == 'Storage::File' &&
      content.video? 
    end
    
    def survey?
      content.present? && 
      content.class.name == 'Survey::Entity'
    end  
    
    def document_or_video?
      content.present? && 
      content.class.name == 'Storage::File'
    end
    
    def document?
      content.present? && 
      content.class.name == 'Storage::File' && 
      content.document?
    end
    
    def recording?
      content.present? &&
      content.class.name == 'Meeting::Recording'
    end
    
    def editable?
      true
    end                        
  
    private 
    
    def set_position
      p = section.lections.ordered.last&.position || 0
      self.position = p + 1 
    end
    
    def destroy_content
      content.destroy if survey?
    end  
  end
end