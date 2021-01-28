module Course
  class Entity < ApplicationRecord
    attr_accessor :image
    
    belongs_to :user
    belongs_to :category, class_name: 'Course::Category',
                          foreign_key: :course_category_id
    
    has_one :price, class_name: 'Course::Price', 
                    foreign_key: :course_id,
                    dependent: :destroy
                    
    has_many :sections, class_name: 'Course::Section',
                        foreign_key: :course_id,
                        dependent: :destroy
    
    validates :title, presence: true, length: { maximum: 60 }
    validates :sub_title, length: { maximum: 120 }
    
    after_create -> { create_price }
    
    def image=(blob)
    end                     
    
  end
end    