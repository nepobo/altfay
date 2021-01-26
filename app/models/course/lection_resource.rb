module Course
  class LectionResource < ApplicationRecord
    belongs_to :lection, class_name: 'Course::Lection',
                         foreign_key: :course_lection_id
                         
    belongs_to :content, polymorphic: true            
  end
end