class Company < ApplicationRecord
  belongs_to :admin, class_name: "User", foreign_key: :user_id, required: false
  has_many :users, dependent: :nullify
  has_many :subscriptions, class_name: "Company::Subscription",
                           foreign_key: :company_id,
                           dependent: :destroy
  has_many :pupils, through: :subscriptions
  has_many :groups, class_name: "Company::Group",
                    foreign_key: :company_id,
                    dependent: :destroy
  
  validates :name, presence: true
  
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
  
  def users_and_pupils
    u_ids = pupils.pluck(:id) + users.pluck(:id)
    User.where(id: u_ids)
  end  
  
  def to_param
    id
  end 
end  
