module Course
  class Price
    belongs_to :course, class_name: 'Course::Entity',
                        foreign_key: :course_id    
                    
  end
end 