module Course
  module Transformation
    class Book < ApplicationRecord
      enum status: [ :initialized,
                     :generating,
                     :ready,
                     :failed ]
      
      belongs_to :license, class_name: 'Course::License',
                           foreign_key: :license_id
                           
      before_destroy :destroy_on_media_server
      
      def user_name
        license.user&.full_name
      end
      
      def code_day
        return 0 if survey.blank?
        day_of_birth = survey.day_of_birth
        return day_of_birth if day_of_birth <= 22
        day_of_birth.digits.sum
      end
      
      def code_month
        return 0 if survey.blank?
        survey.month_of_birth
      end
      
      def code_year
        return 0 if survey.blank?
        year_of_birth = survey.year_of_birth
        sum_of_digits = year_of_birth.digits.sum
        return sum_of_digits if sum_of_digits <= 22
        sum_of_digits.digits.sum
      end      
      
      def url
        [ app_config.media_server_url, 
          'transformation_course_books/', 
          self.id,
          "?t=Осознанная трансформация #{self.license&.user&.full_name}" ].join
      end  
      
      private
      
      def destroy_on_media_server
        Media::DestroyTransformationCourseBook.new(self).perform
      end
      
      def survey
        license.course_transformation_survey
      end                    
    end
  end
end 