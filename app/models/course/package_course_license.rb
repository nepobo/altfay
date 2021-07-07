module Course
  class PackageCourseLicense < Course::License
    belongs_to :package, class_name: 'Course::PackageCourse',
                         foreign_key: :course_id

    has_many :children, class_name: 'Course::License',
                        foreign_key: :package_license_id,
                        dependent: :destroy

    after_create :set_expiration_date

    after_discard do
      children.discard_all
    end

    after_undiscard do
      children.undiscard_all
    end

    def package_licenses_for_user(user)
      children.joins(course: :package_items)
              .where('course_licenses.user_id = ?', user.id)
              .kept
              .order('course_package_items.position ASC')
    end

    def progress
      return 0 if children.blank?
      total_progress = children.includes(:course).map(&:progress).sum
      (total_progress / children.size).round(0)
    end

    private

      def set_expiration_date
        return unless package.expiry_period.present? &&
                      package.expiry_period > 0

        update(expires_at: Time.current + package.expiry_period.months)
      end
  end
end