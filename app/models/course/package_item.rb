module Course
  class PackageItem < ApplicationRecord
    belongs_to :package, class_name: 'Course::PackageCourse',
                         foreign_key: :package_id

    belongs_to :course, class_name: 'Course::GeneralCourse',
                        foreign_key: :course_id

    validates :course, uniqueness: { scope: :package }

    before_create :set_position

    scope :ordered, -> { order('position ASC') }

    private

      def set_position
        p = package.package_items.ordered.last&.position || 0
        self.position = p + 1
      end
  end
end