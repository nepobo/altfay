module Course
  class LectionTracker < ApplicationRecord
    belongs_to :lection, class_name: 'Course::Lection',
                         foreign_key: :lection_id
                         
    belongs_to :license, class_name: 'Course::License',
                         foreign_key: :license_id
    
    validates :license, uniqueness: { scope: :lection }
    
    scope :completed, -> { where.not(completed_at: nil) }
    scope :visited, -> { where.not(last_visited_at: nil)
                              .order(last_visited_at: :desc) }
    
    def complete
      update_attributes(completed_at: Time.zone.now)
    end           
  end
end