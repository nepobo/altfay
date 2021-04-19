module Course
  module Transformation
    class TaskItem < ApplicationRecord
      belongs_to :task, class_name: 'Course::Transformation::Task',
                        foreign_key: :task_id
                        
      before_create :set_position                  
                        
      scope :ordered, -> { order(:position) }
      
      private
      
      def set_position
        p = task.items.ordered.last&.position || 0
        self.position = p + 1 
      end                 
    end
  end
end      