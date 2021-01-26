module Course
  class Category < ApplicationRecord
    extend FriendlyId
    
    translates :name
    
    friendly_id :name, use: :slugged
    
    has_many :courses, class_name: 'Course::Entity',
                       foreign_key: :course_category_id,
                       dependent: :nullify

    validates :name, :slug, presence: true
    validates :slug, :name, uniqueness: true
    
    active_admin_translates :name do
      validates_presence_of :name
    end
    
    scope :ordered, -> { order(:name) } 
  end
end 