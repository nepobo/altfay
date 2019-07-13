class User::Article < ApplicationRecord
  self.table_name = "user_articles"
  extend FriendlyId
  friendly_id :title, use: :slugged
  
  belongs_to :author, class_name: 'User', foreign_key: :user_id
  
  validates :title, :content, :teaser, presence: true
  validates :slug, uniqueness: true
                                           
  mount_uploader :hero_image, UserArticlesHeroImageUploader
  validates :hero_image, 
         presence: true, 
         file_size: { 
            less_than_or_equal_to: 5.megabytes 
         }
         
  scope :published, -> { where(published: true) }       
  scope :ordered, -> { order(created_at: :desc) }
  scope :with_title, -> (search) { where("title ILIKE ?", "%#{search}%") }
  
  def publish
    update_attributes(published: true, published_at: Time.current)
  end
  
  def unpublish
    update_attributes(published: false, published_at: nil)
  end    
  
  def to_param
    id
  end
end
