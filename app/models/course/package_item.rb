module Course
  class PackageItem < ApplicationRecord
    belongs_to :package, class_name: 'Course::PackageCourse',
                         foreign_key: :package_id

    belongs_to :course, class_name: 'Course::GeneralCourse',
                        foreign_key: :course_id

    validates :course, uniqueness: { scope: :package }                        
  end
end