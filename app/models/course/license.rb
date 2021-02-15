module Course
  class License < ApplicationRecord
    belongs_to :user
    belongs_to :course, class_name: 'Course::Entity',
                        foreign_key: :course_id
    belongs_to :order, class_name: 'Shop::Order',
                       foreign_key: :order_id,
                       required: :false      
  
  end  
end  