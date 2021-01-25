module Course
  class Category
    has_many :courses, class_name: 'Course::Entity',
                       foreign_key: :course_category_id
                       dependent: :nullify
    
    validates :name, presence: true                
  end
end 