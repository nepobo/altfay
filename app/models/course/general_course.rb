module Course
  class GeneralCourse < Course::Entity
    has_many :package_items, class_name: 'Course::PackageItem',
                             foreign_key: :course_id,
                             dependent: :destroy
  end
end