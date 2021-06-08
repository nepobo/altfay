class Company < ApplicationRecord
  include Bitfields
  
  resourcify
  
  enum company_type: [:default, :school, :lms]
  
  belongs_to :admin, class_name: 'User', 
                     foreign_key: :user_id, 
                     required: false
  
  has_one :page, class_name: 'PersonalPage', dependent: :destroy
  
  has_many :users, dependent: :nullify 
  
  has_many :subscriptions, class_name: 'Company::Subscription',
                           foreign_key: :company_id,
                           dependent: :destroy
  
  has_many :subscribers, through: :subscriptions, source: :user
  
  has_many :company_groups, class_name: 'Company::CompanyGroup',
                    foreign_key: :company_id,
                    dependent: :destroy
  
  has_many :groups, class_name: 'Group',
                    foreign_key: :company_id,
                    dependent: :destroy
                    
  has_many :subjects, dependent: :destroy

  has_many :assignments, class_name: 'Company::Assignment',
                         dependent: :destroy
                             
  after_create :create_personal_page                  
  
  validates :name, presence: true
  
  accepts_nested_attributes_for :page, allow_destroy: false
  
  delegate :subdomain, to: :page, allow_nil: true
  
  bitfield :global_config,
    1 => :disable_sending_files_in_chat_for_pupils,
    2 => :use_simple_login,
    4 => :show_on_organizations_page
    
  bitfield :bbb_config,
    1 => :record_all_meetings,
    2 => :allow_listen_only_mode
  
  alias company_subjects subjects
    
  def add_subscriber(user)
    return false unless user.present?
    return true if has_subscriber?(user)
    subscriptions.create!(user_id: user.id)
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
    User.with_role(:tutor).where(company_id: self.id)
  end
  
  def pupils
    User.with_role(:pupil).where(company_id: self.id)
  end
  
  def public_meetings
    Meeting.left_outer_joins(:meeting_participants)
           .owned_by(tutors.pluck(:id))
           .access_public         
           .ordered
           .distinct
  end
  
  def remove_user(user, originator)
    user.update_attributes(company_id: nil)
    #Notification::Creator.new(user: user,
    #                          originator: originator,
    #                          topic: Notifications.topics[:removed_from_company],
    #                          source: originator)
    #                     .perform
  end  

  private 
  
  def create_personal_page
    return true if page.present?
    subdomain = "#{(0...6).map { (65 + rand(26)).chr }.join.downcase}"
    personal_page = build_page(subdomain: subdomain)
    personal_page.save
  end  
end  
