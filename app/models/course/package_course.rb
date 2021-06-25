module Course
  class PackageCourse < Course::Entity
    has_many :package_items, class_name: 'Course::PackageItem',
                             foreign_key: :package_id,
                             dependent: :destroy

    has_many :courses, through: :package_items

    def add_courses(course_ids)
      course_ids.each do |course_id|
        next if package_items.exists?(course_id: course_id)
        package_items.create!(course_id: course_id)
      end
      true
    rescue => e
      Rollbar.error(e)
      false
    end

    def delete_courses(course_ids)
      items = package_items.where(course_id: course_ids)
      items.destroy_all if items
    end
  end
end