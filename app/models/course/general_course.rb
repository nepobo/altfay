module Course
  class GeneralCourse < Course::Entity
    has_many :package_items, class_name: 'Course::PackageItem',
                             foreign_key: :course_id,
                             dependent: :destroy

    def generate_license_for(user:, order_id: nil)
      return false unless user
      return true if user.licensed_courses.include?(self)

      license = user.course_licenses.new(course_id: self.id,
                                         type: 'Course::GeneralCourseLicense')

      if self.expiry_period.present? && self.expiry_period > 0
        license.expires_at = Time.current + self.expiry_period.months
      end

      license.order_id = order_id if order_id.present?

      license.save
    end
  end
end