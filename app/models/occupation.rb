class Occupation < ApplicationRecord
  extend FriendlyId
  
  translates :title
  
  active_admin_translates :title do
    validates_presence_of :title
  end
  
  friendly_id :title, use: :slugged
  
  has_and_belongs_to_many :users
  belongs_to :parent, class_name: "Occupation", required: false
  has_many :children, class_name: "Occupation", foreign_key: :parent_id
  
  validates :title, :slug, presence: true
  validates :slug, :title, uniqueness: true
  
  scope :ordered, -> { order(position: :desc) }
  scope :root, -> { where(parent_id: nil) }
  
  def self.with_published_pages_for_locale(locale)
    joins(users: :page)
     .where("user_personal_pages.show_#{locale.to_s}_version IS TRUE")
  end  
  
  #def should_generate_new_friendly_id?
  #  title_changed?
  #end
  
  def to_param
    slug
  end
end
