module Course
  class Entity < ApplicationRecord
    extend FriendlyId
    
    friendly_id :title, use: :slugged
    
    enum status: { draft: 0, internal: 1, for_sale: 2 }
    
    belongs_to :user
    belongs_to :category, class_name: 'Course::Category',
                          foreign_key: :course_category_id
    
    has_one :course_price, class_name: 'Course::Price', 
                           foreign_key: :course_id,
                           dependent: :destroy
                    
    has_many :sections, -> { ordered },
                        class_name: 'Course::Section',
                        foreign_key: :course_id,
                        dependent: :destroy
                        
    has_many :lections, through: :sections 
    
    has_many :lection_trackers, class_name: 'Course::LectionTracker',
                                foreign_key: :course_id
    
    validates :title, presence: true, length: { maximum: 60 }
    validates :sub_title, length: { maximum: 120 }
    validates :slug, :title, uniqueness: true
    
    after_create -> { create_course_price }
    
    accepts_nested_attributes_for :course_price, update_only: true
    
    delegate :price, :discount_price, to: :course_price
    
    scope :with_title, 
     -> (query) { where("lower(title) LIKE ?", "%#{query.try(:downcase)}%") }
    
    scope :ordered, -> { order(:title) } 
    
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
    
    def progress(user:)
      return 0 if lections.blank?
      completed_lections = lection_trackers.for_user(user)
                                           .completed
                                           .size
                                           .to_f 
      total_lections = lections.size.to_f
      (completed_lections / total_lections * 100).round(0)
    end
    
    def last_visited_lection_by(user)
      return lections.ordered.first if lection_trackers.for_user(user)
                                                       .visited
                                                       .blank?
      lection_trackers.for_user(user).visited.first.lection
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