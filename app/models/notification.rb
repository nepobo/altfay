class Notification < ApplicationRecord
  enum topic: [ :added_to_company,
                :removed_from_company,
                :added_to_tutor_contacts,
                :removed_from_tutor_contacts ]
  
  belongs_to :user
  
  belongs_to :originator, class_name: 'User',
                          foreign_key: :originator_id,
                          required: false
  
  belongs_to :source, polymorphic: true, required: false
  
  scope :unread, -> { where(is_read: false) }
  
  def self.for_user(u)
    return none unless u
    where(user_id: u.id).order(:created_at)
  end  
  
  def avatar_url
    originator.present? ? originator.avatar.url : ''
  end  
  
  def message
    case topic
    when Notification.topics[:added_to_company]
      added_to_company_message
    when Notification.topics[:removed_from_company]
      removed_from_company_message
    when Notification.topics[:added_to_tutor_contacts]
      added_to_tutor_contacts_message
    when Notification.topics[:removed_from_tutor_contacts]
      removed_from_tutor_contacts_message    
    else
      ''  
    end   
  end  
  
  def read
    update_attributes(is_read: true)
  end
  
  private 
  
  def added_to_company_message
    I18n.t('notifications.added_to_company')
  end
  
  def removed_from_company
    I18n.t('notifications.removed_from_company')
  end
  
  def added_to_tutor_contacts
    I18n.t('notifications.added_to_tutor_contacts')
  end
  
  def removed_from_tutor_contacts_message
    I18n.t('notifications.removed_from_tutor_contacts')
  end  
end  
