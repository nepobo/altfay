module Course
  class License < ApplicationRecord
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

    validates :course, uniqueness: { scope: :user },
                       if: -> { self.package_license_id.blank? }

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
  end
end