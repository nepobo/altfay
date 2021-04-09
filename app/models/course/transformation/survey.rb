module Course
  module Transformation
    class Survey < ApplicationRecord
      belongs_to :license, class_name: 'Course::License',
                           foreign_key: :license_id
            
      validates :email, :full_name, :birthdate, :birthtime, 
                :city, :mother_name, :mother_birthdate, :time_per_day,
                :father_name, :father_birthdate, presence: true
    end
  end
end 