module Course
  class LectionTracker < ApplicationRecord
    belongs_to :lection, class_name: 'Course::Lection',
                         foreign_key: :lection_id
    belongs_to :user
    belongs_to :course, class_name: 'Course::Entity',
                        foreign_key: :course_id
    
    validates :user, uniqueness: { scope: :lection }
    
    scope :for_user, -> (user) { where(user_id: user.id) }
    scope :completed, -> { where.not(completed_at: nil) }
    scope :visited, -> { where.not(last_visited_at: nil)
                              .order(last_visited_at: :desc) }
    
    def complete
      update_attributes(completed_at: Time.zone.now)
    end           
  end
end