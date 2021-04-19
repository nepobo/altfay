module Course
  module Transformation
    class Task < ApplicationRecord
      #task items variants
      LETTING_GO_OF_SOULS  = 'letting_go_of_souls' #Отпускание душ постановление 
      GENERIC_DECREE_FATHER = 'generic_decree_father' #Родовое постановление
      GENERIC_DECREE_MOTHER = 'generic_decree_mother' #Родовое постановление
      
      belongs_to :license, class_name: 'Course::License',
                           foreign_key: :license_id
                           
      has_many :items, class_name: 'Course::Transformation::TaskItem',
                       foreign_key: :task_id,
                       dependent: :destroy
      
      before_create :set_position
      
      scope :ordered, -> { order(:position) }
      scope :not_completed, -> { where(completed_at: nil) }
      scope :completed, -> { where.not(completed_at: nil) }
      scope :completed_today, -> { where("DATE(completed_at) = ?", Date.today) }
      
      def complete
        update_attributes(completed_at: Time.zone.now)
      end  
      
      private
      
      def set_position
        p = license.course_transformation_tasks
                   .ordered
                   .last&.position || 0
        self.position = p + 1 
      end                    
    end
  end
end      