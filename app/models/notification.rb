class Notification < ApplicationRecord
  belongs_to :user
  belongs_to :notificatable, polymorphic: true
  
  scope :unread, -> { where(is_read: false) }
  
  def self.for_user(u)
    return none unless u
    where(user_id: u.id).order(:created_at)
  end  
  
  def avatar_url
    case self.notificatable_type
    when 'Invitation'
      notificatable.tutor.present? ? notificatable.tutor.avatar.url : ''
    else 
      ''
    end
  end  
  
  def message
    case self.notificatable_type
    when "Invitation"
      invitation_notification_message       
    else 
      ""
    end    
  end  
  
  def read
    update_attributes(is_read: true)
  end
  
  private 
  
  def invitation_notification_message
    if notificatable.group.present? 
      I18n.t("invitation.notification_text_with_group", 
               tutor_name: notificatable.tutor.full_name, 
               group_name: notificatable.group.name
            )
    else 
      I18n.t("invitation.notification_text", 
             tutor_name: notificatable.tutor.full_name)
    end
  end  
end  
