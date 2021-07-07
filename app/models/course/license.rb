module Course
  class License < ApplicationRecord
    include Discard::Model

    belongs_to :user

    belongs_to :course, class_name: 'Course::Entity',
                        foreign_key: :course_id

    belongs_to :order, class_name: 'Shop::Order',
                       foreign_key: :order_id,
                       required: false

    belongs_to :group, required: false

    has_many :survey_answers, class_name: 'Survey::Answer',
                              foreign_key: :license_id,
                              dependent: :destroy

    # transformation course
    #has_one :course_transformation_survey, class_name: 'Course::Transformation::Survey',
    #                                       foreign_key: :license_id,
    #                                       dependent: :destroy

    #has_one :course_transformation_book, class_name: 'Course::Transformation::Book',
    #                                     foreign_key: :license_id,
    #                                     dependent: :destroy

    #has_many :course_transformation_tasks, class_name: 'Course::Transformation::Task',
    #                                       foreign_key: :license_id,
    #                                       dependent: :destroy
    # end transformation course

    validate :license_uniqueness, on: :create

    scope :root, -> { where(package_license_id: nil) }

    def self.with_title(title)
      joins(:course)
      .where('lower(course_entities.title) LIKE ? OR
              lower(course_entities.sub_title) LIKE ?',
              "%#{title.try(:downcase)}%",
              "%#{title.try(:downcase)}%")
    end

    def self.ordered
      joins(:course).order('course_entities.title')
    end

    def start_date
      self.started_at
    end

    def started?
      self.started_at.present?
    end

    def start
      return if started?
      update(started_at: Time.zone.now)
    end

    private

      def license_uniqueness
        #dont validate for package items
        return if self.package_license_id.present?

        if Course::License.kept.exists?(user_id: self.user_id,
                                        course_id: self.course_id,
                                        package_license_id: nil)
           errors.add(:base, 'Dublicate license')
        end
      end
  end
end