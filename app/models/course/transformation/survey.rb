module Course
  module Transformation
    class Survey < ApplicationRecord
      belongs_to :license, class_name: 'Course::License',
                           foreign_key: :license_id
            
      validates :email, :full_name, :birthdate, :birthtime, 
                :city, :mother_name, :mother_birthdate, :time_per_day,
                :father_name, :father_birthdate, :gender, presence: true
      
      def day_of_birth
        date_of_birth.day
      end
      
      def month_of_birth
        date_of_birth.month
      end
      
      def year_of_birth
        date_of_birth.year
      end
      
      def first_name
        name_words = self.full_name.split
        name_words.size >= 2 ? name_words[1] : self.full_name
      end  
                
      private
      
      def date_of_birth
        Date.parse(self.birthdate)
      end            
    end
  end
end 