module Course
  class LectionLink < ApplicationRecord
    belongs_to :lection, class_name: 'Course::Lection',
                         foreign_key: :course_lection_id                  
                            
    with_options presence: true do
      validates :name
      validates :url
    end                  
  end
end