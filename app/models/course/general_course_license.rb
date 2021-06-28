module Course
  class GeneralCourseLicense < Course::License
    belongs_to :package_license, class_name: 'Course::PackageCourseLicense',
                                 foreign_key: :package_license_id,
                                 required: false

    has_many :lection_trackers, class_name: 'Course::LectionTracker',
                                foreign_key: :license_id,
                                dependent: :destroy

    after_create :set_expiration_date

    def start_date
      #lection_trackers.visited.first&.created_at
      self.started_at
    end

    def last_visited_lection
      return course.lections.ordered.first if lection_trackers.visited
                                                              .blank?
      lection_trackers.visited.first.lection
    end

    def progress
      return 0 if course.lections.blank?
      completed_lections = lection_trackers.completed
                                           .size
                                           .to_f
      total_lections = course.lections.size.to_f
      (completed_lections / total_lections * 100).round(0)
    end

    def started?
      self.started_at.present?
    end

    def start
      return if started?
      update(started_at: Time.zone.now)
    end

    private

      def set_expiration_date
        expiry_period = package_license ?
                        package_license.course.expiry_period :
                        course.expiry_period

        return unless expiry_period.present? && expiry_period > 0

        update(expires_at: Time.current + expiry_period.months)
      end
  end
end