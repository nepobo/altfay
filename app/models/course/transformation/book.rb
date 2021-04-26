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
        code_ek9
      end
      
      def code_month
        code_ek25
      end
      
      def code_year
        code_ek41
      end      
      
      def father_code_1
        code_ek17
      end
      
      def father_code_2
        code_ek49
      end
      
      def father_code_3
        code_ek134
      end
      
      def mother_code_1
        code_ek33
      end
      
      def mother_code_2
        code_ek65
      end
      
      def mother_code_3
        code_ek135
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
      
      def code_ek57
        code = code_ek9 + code_ek25 + code_ek41
        process_code(code)
      end
      
      def code_ek9
        day_of_birth = survey.day_of_birth
        process_code(day_of_birth)
      end
      
      def code_ek25
        survey.month_of_birth
      end
      
      def code_ek41
        year_of_birth = survey.year_of_birth
        sum_of_digits = year_of_birth.digits.sum
        process_code(sum_of_digits)
      end
      
      def code_ek17
        code = code_ek9 + code_ek25
        process_code(code)
      end
      
      def code_ek49
        code = code_ek41 + code_ek57
        process_code(code)
      end
      
      def code_ek134
        code = code_ek17 + code_ek49
        process_code(code)
      end
      
      def code_ek33
        code = code_ek25 + code_ek41
        process_code(code)
      end
      
      def code_ek65
        code = code_ek9 + code_ek57
        process_code(code)
      end
      
      def code_ek135
        code = code_ek33 + code_ek65
        process_code(code)
      end  
      
      def process_code(code)
        return code if code <= 22
        code.digits.sum
      end                   
    end
  end
end 