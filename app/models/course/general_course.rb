module Course
  class GeneralCourse < Course::Entity
    def generate_license_for(user:, order_id: nil, group_id: nil)
      return false unless user
      return true if user.course_licenses
                         .kept
                         .exists?(course_id: self.id, package_license_id: nil)

      license = user.course_licenses.new(course_id: self.id,
                                         type: 'Course::GeneralCourseLicense',
                                         order_id: order_id,
                                         group_id: group_id)

      if self.expiry_period.present? && self.expiry_period > 0
        license.expires_at = Time.current + self.expiry_period.months
      end

      license.save
    end
  end
end