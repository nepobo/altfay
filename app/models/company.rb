class Company < ApplicationRecord
  resourcify
  
  enum company_type: [ :default, :school ]
  
  belongs_to :admin, class_name: "User", foreign_key: :user_id, required: false
  has_one :page, class_name: "PersonalPage", dependent: :destroy
  has_many :users, dependent: :nullify 
  has_many :subscriptions, class_name: "Company::Subscription",
                           foreign_key: :company_id,
                           dependent: :destroy
  has_many :subscribers, through: :subscriptions, source: :user
  has_many :groups, class_name: "Company::Group",
                    foreign_key: :company_id,
                    dependent: :destroy
  has_many :subjects, dependent: :destroy
  has_many :assignments, class_name: "Company::Assignment",
                         dependent: :destroy
  has_many :meetings, through: :groups
                    
  after_create :create_personal_page                  
  
  validates :name, presence: true
  
  accepts_nested_attributes_for :page, allow_destroy: false
  
  alias company_subjects subjects
  
  def public_meetings
    Meeting.owned_by(users.pluck(:id))
           .where(access_mode: Meeting.access_modes[:public])
  end  
  
  def add_subscriber(user)
    return unless user.present?
    return if has_subscriber?(user)
    subscriptions.create(user_id: user.id)
  end
  
  def has_subscriber?(user)
    return false unless user.present?
    return true if admin == user
    subscriptions.find_by_user_id(user.id).present?
  end 
  
  def contacts
    User.where(id: [subscriber_ids + user_ids].flatten.uniq).ordered
  end
  
  def tutors
    User.joins(:roles)
        .where("roles.resource_id = ? AND 
                roles.resource_type = ? 
                AND roles.name = ?", self.id, "Company", "tutor")
  end
  
  def pupils
    User.joins(:roles)
        .where("roles.resource_id = ? AND 
                roles.resource_type = ? 
                AND roles.name = ?", self.id, "Company", "pupil")
  end  

  private 
  
  def create_personal_page
    return true if page.present?
    subdomain = "#{(0...6).map { (65 + rand(26)).chr }.join.downcase}"
    personal_page = build_page(subdomain: subdomain)
    personal_page.save
  end  
end  
