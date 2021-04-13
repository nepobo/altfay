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
      
      private
      
      def destroy_on_media_server
        Media::DestroyTransformationCourseBook.new(self).perform
      end                  
    end
  end
end 