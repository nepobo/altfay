module Course
  class PackageCourse < Course::Entity
    has_many :package_items, class_name: 'Course::PackageItem',
                             foreign_key: :package_id,
                             dependent: :destroy

    has_many :courses, -> { order('course_package_items.position ASC') },
                           through: :package_items

    def add_courses(course_ids, update_licenses = false)
      course_ids.each do |course_id|
        next if package_items.exists?(course_id: course_id)
        package_items.create!(course_id: course_id)
      end

      if update_licenses
        CourseJobs::CreatePackageLicensesJob.perform_async(course_ids, self)
      end

      true
    rescue => e
      Rollbar.error(e)
      false
    end

    def delete_courses(course_ids, update_licenses = false)
      items = package_items.where(course_id: course_ids)
      items.destroy_all if items
      if update_licenses
        CourseJobs::DestroyPackageLicensesJob.perform_async(course_ids, self)
      end
    end

    def total_video_duration
      courses.map(&:total_video_duration).sum
    end

    def total_lection_resources
      courses.map(&:total_lection_resources).sum
    end

    def total_lections
      courses.map(&:total_lections).sum
    end

    def generate_license_for(user:, order_id: nil, group_id: nil)
      return false unless user
      return true if user.course_licenses
                         .kept
                         .exists?(course_id: self.id)

      license = user.course_licenses.new(course_id: self.id,
                                         type: 'Course::PackageCourseLicense',
                                         order_id: order_id,
                                         group_id: group_id)

      return false unless license.save

      courses.each do |course|
        user.course_licenses
            .create(course_id: course.id,
                    type: 'Course::GeneralCourseLicense',
                    order_id: order_id,
                    group_id: group_id,
                    package_license_id: license.id)
      end
    end

    def preview_enabled?
      true
    end
  end
end