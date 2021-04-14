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
      
      def code1
        return 1 if survey.blank?
      end
      
      def code2
        return 1 if survey.blank?
      end
      
      def code3
        return 1 if survey.blank?
      end      
      
      def url
        [ app_config.media_server_url, 
          'transformation_course_books/', 
          self.id,
          "?t=#{self.license&.user&.full_name}" ].join
      end  
      
      private
      
      def destroy_on_media_server
        Media::DestroyTransformationCourseBook.new(self).perform
      end
      
      def survey
        license.survey
      end                    
    end
  end
end 