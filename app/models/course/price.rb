module Course
  class Price < ApplicationRecord
    belongs_to :course, class_name: 'Course::Entity',
                        foreign_key: :course_id    
                    
  end
end 