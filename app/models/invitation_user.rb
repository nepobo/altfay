class InvitationUser < ApplicationRecord
  belongs_to :invitation
  belongs_to :user
  
  validates :user, uniqueness: {
    scope: :invitation,
    message: 'duplicated within invitation scope'
  }
  
  scope :ordered, -> { order(created_at: :desc) }
  
  def self.search_by_user_name(query) 
    joins(:user)
    .where("lower(CONCAT_WS(' ', users.first_name, users.last_name)) LIKE ?",
           "%#{query.try(:downcase)}%")    
  end
end  