module Course
  module Transformation
    class SurveyInstance < ApplicationRecord
      belongs_to :user
      belongs_to :survey, class_name: 'Course::Transformation::Survey',
                          foreign_key: :survey_id
      
      validates :email, :full_name, :birthdate, :birthtime, 
                :city, :mother_name, :mother_birthdate,
                :father_name, :father_birthdate, presence: true

      validates :survey, uniqueness: {
        scope: :user,
        message: 'duplicated within survey scope',
      }          
    end
  end
end 