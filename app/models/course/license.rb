module Course
  class License < ApplicationRecord
    belongs_to :user

    belongs_to :course, class_name: 'Course::Entity',
                        foreign_key: :course_id

    belongs_to :order, class_name: 'Shop::Order',
                       foreign_key: :order_id,
                       required: false

    belongs_to :group, required: false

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

    validates :course, uniqueness: { scope: :user }
  end
end