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
                                         
    has_many :course_transformation_tasks, class_name: 'Course::Transformation::Task',
                                           foreign_key: :license_id,
                                           dependent: :destroy
    # end transformation course                                                                            
    
    validates :course, uniqueness: { scope: :user }                                                    
    
    def start_date
      #lection_trackers.visited.first&.created_at
      self.started_at
    end  
    
    def last_visited_lection
      return course.lections.ordered.first if lection_trackers.visited
                                                              .blank?
      lection_trackers.visited.first.lection
    end
    
    def progress
      course.transformation? ?
      transformation_course_progress :
      general_course_progress
    end 
    
    def started?
      self.started_at.present?
    end
    
    def start
      return if started?
      update_attributes(started_at: Time.zone.now)
    end  
    
    private 
    
    def general_course_progress
      return 0 if course.lections.blank?
      completed_lections = lection_trackers.completed
                                           .size
                                           .to_f 
      total_lections = course.lections.size.to_f
      (completed_lections / total_lections * 100).round(0)
    end
    
    def transformation_course_progress
      return 0 unless started?
      return 10 if started? && course_transformation_survey.blank?
      return 15 if course_transformation_survey.present? &&
                   course_transformation_book.blank?
      return 20 if course_transformation_book.present? && 
                   course_transformation_tasks.completed.blank? 
      
      if (tasks = course_transformation_tasks).any?
         (20 + 80.0 / tasks.size * tasks.completed.size).round(0)
      else
        25
      end              
    end                                   
  end  
end  