module Course
  module Transformation
    class Survey < ApplicationRecord
      belongs_to :user
      has_many :instances, class_name: 'Course::Transformation::SurveyInstance',
                           foreign_key: :survey_id,
                           dependent: :restrict_with_error
      
      validates :name, presence: true
    end
  end
end 