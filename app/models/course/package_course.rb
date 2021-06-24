module Course
  class PackageCourse < Course::Entity
    has_many :items, class_name: 'Course::GeneralCourse',
                     foreign_key: :package_id,
                     dependent: :nullify
  end
end