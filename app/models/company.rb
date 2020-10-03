class Company < ApplicationRecord
  belongs_to :admin, class_name: "User", foreign_key: :user_id, required: false
  has_one :page, class_name: "PersonalPage", dependent: :destroy
  has_many :users, dependent: :nullify 
  has_many :subscriptions, class_name: "Company::Subscription",
                           foreign_key: :company_id,
                           dependent: :destroy
  has_many :pupils, through: :subscriptions
  has_many :groups, class_name: "Company::Group",
                    foreign_key: :company_id,
                    dependent: :destroy
                    
  after_create :create_personal_page                  
  
  validates :name, presence: true
  
  accepts_nested_attributes_for :page, allow_destroy: false
  
  def public_meetings
    Meeting.owned_by(users.pluck(:id))
           .where(access_mode: Meeting.access_modes[:public])
  end  
  
  def add_subscriber(user, group_id=nil)
    return unless user.present?
    return if has_subscriber?(user)
    subscriptions.create(user_id: user.id)
    groups.find_by_id(group_id)&.add_member(user) if group_id
  end
  
  def has_subscriber?(user)
    return false unless user.present?
    return true if admin == user
    subscriptions.find_by_user_id(user.id).present?
  end 
  
  def contacts
    u_ids = pupils.pluck(:id) + users.pluck(:id)
    User.where(id: u_ids).ordered
  end
  
  def to_param
    id
  end
  
  private 
  
  def create_personal_page
    return true if page.present?
    subdomain = "#{(0...6).map { (65 + rand(26)).chr }.join.downcase}"
    personal_page = build_page(subdomain: subdomain)
    personal_page.save
  end  
end  
