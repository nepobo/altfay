module Course
  module Transformation
    class TaskItem < ApplicationRecord
      belongs_to :task, class_name: 'Course::Transformation::Task',
                        foreign_key: :task_id
                        
      before_create :set_position                  
                        
      scope :ordered, -> { order(:position) }
      scope :not_completed, -> { where(completed_at: nil) }
      
      def complete
        update_attributes(completed_at: Time.zone.now)
        if task.items.not_completed.blank?
          task.complete
        end  
      end  
      
      private
      
      def set_position
        p = task.items.ordered.last&.position || 0
        self.position = p + 1 
      end                 
    end
  end
end      