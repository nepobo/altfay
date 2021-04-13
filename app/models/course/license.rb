module Course
  class License < ApplicationRecord
    belongs_to :user
    belongs_to :course, class_name: 'Course::Entity',
                        foreign_key: :course_id
    belongs_to :order, class_name: 'Shop::Order',
                       foreign_key: :order_id,
                       required: false
                       
    belongs_to :group, class_name: 'User::Group',
                       foreign_key: :group_id,
                       required: false                 
    
    has_many :lection_trackers, class_name: 'Course::LectionTracker',
                                foreign_key: :license_id,
                                dependent: :destroy
    
    # transformation course                            
    has_one :course_transformation_survey, class_name: 'Course::Transformation::Survey',
                                           foreign_key: :license_id,
                                           dependent: :destroy
                                           
    has_one :course_transformation_book, class_name: 'Course::Transformation::Book',
                                         foreign_key: :license_id,
                                         dependent: :destroy
    # end transformation course                                                                            
    
    validates :course, uniqueness: { scope: :user }                                                    
    
    def start_date
      lection_trackers.visited.first&.created_at
    end  
    
    def last_visited_lection
      return course.lections.ordered.first if lection_trackers.visited
                                                              .blank?
      lection_trackers.visited.first.lection
    end
    
    def progress
      return 0 if course.lections.blank?
      completed_lections = lection_trackers.completed
                                           .size
                                           .to_f 
      total_lections = course.lections.size.to_f
      (completed_lections / total_lections * 100).round(0)
    end 
    
    def started?
      start_date.present?
    end                               
  end  
end  