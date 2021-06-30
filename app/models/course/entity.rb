module Course
  class Entity < ApplicationRecord
    extend FriendlyId

    INTERNAL = 0
    FOR_SALE = 1

    friendly_id :title, use: :slugged

    enum status: { internal: INTERNAL,
                   for_sale: FOR_SALE }

    belongs_to :user

    belongs_to :category, class_name: 'Course::Category',
                          foreign_key: :course_category_id

    belongs_to :promo_video, class_name: 'Storage::File',
                             foreign_key: :promo_video_id,
                             required: false

    has_one :course_price, class_name: 'Course::Price',
                           foreign_key: :course_id,
                           dependent: :destroy

    has_many :sections, -> { ordered },
                        class_name: 'Course::Section',
                        foreign_key: :course_id,
                        dependent: :destroy

    has_many :lections, through: :sections

    has_many :licenses, class_name: 'Course::License',
                        foreign_key: :course_id,
                        dependent: :destroy

    has_many :users, through: :licenses                    

    has_many :group_contents, as: :contentable,
                              class_name: 'Group::Content',
                              dependent: :destroy

    has_many :groups, through: :group_contents

    has_many :surveys, class_name: 'Survey::Entity',
                       foreign_key: :course_id

    has_many :package_items, class_name: 'Course::PackageItem',
                             foreign_key: :course_id,
                             dependent: :destroy

    validates :title, presence: true, length: { maximum: 60 }
    validates :sub_title, length: { maximum: 120 }
    validates :slug, :title, uniqueness: true

    after_create -> { create_course_price }

    accepts_nested_attributes_for :course_price, update_only: true

    delegate :price, :discount_price, to: :course_price

    scope :with_title,
     -> (query) { where( "lower(title) LIKE ? OR lower(sub_title) LIKE ?",
                         "%#{query.try(:downcase)}%",
                         "%#{query.try(:downcase)}%" ) }

    scope :ordered, -> { order(:title) }

    scope :enabled_for_distribution, -> { where(enabled_for_distribution: true) }

    def self.root
      joins(:licenses)
      .where(course_licenses: {package_license_id: nil})
    end

    def total_price
      return discount_price if discount_price > 0
      price
    end

    def image_url
      return dev_image_url if Rails.env.development?
      return staging_image_url if Rails.env.staging?
      [app_config.media_server_url,
       "course_images/",
       "#{self.user_id}/",
       self.id,
       ".png?t=#{self.updated_at.to_i}"].join
    end

    def total_video_duration
      video_files = Storage::File.where(id: lections.map(&:content_id),
                               content_type: 'Storage::Video')
      video_files.map(&:duration).compact.sum
    end

    def total_lection_resources
      lections.map { |l| l.resources.size }.sum
    end

    def total_lections
      lections.size
    end

    def free?
      self.price.zero? && for_sale?
    end

    def package?
      self.type == Course::PackageCourse.name
    end

    def preview_enabled?
      lections.any?
    end

    private

    def dev_image_url
      [app_config.media_server_url,
       "course_images/",
       self.id].join
    end

    def staging_image_url
      ['https://storagebeta.altfay.com/',
       'course_images/',
       "#{self.user_id}/",
       self.id,
       ".png?t=#{self.updated_at.to_i}"].join
    end
  end
end