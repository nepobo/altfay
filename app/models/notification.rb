class Notification < ApplicationRecord
  enum topic: [ :added_to_company,
                :removed_from_company,
                :added_to_tutor_contacts,
                :removed_from_tutor_contacts,
                :added_to_group,
                :removed_from_group ]

  belongs_to :user

  belongs_to :originator, class_name: 'User',
                          foreign_key: :originator_id,
                          required: false

  belongs_to :source, polymorphic: true, required: false

  scope :unread, -> { where(is_read: false) }
  scope :ordered, -> { order(created_at: :desc) }

  def self.for_user(u)
    return none unless u
    where(user_id: u.id)
  end

  def avatar_url
    originator.present? ? originator.avatar.url : ''
  end

  def message
    send("#{self.topic}_message")
  rescue => e
    ''
  end

  def read
    update(is_read: true)
  end

  def created_at_s
    self.created_at.strftime('%d.%m.%Y %H:%M')
  end

  private
  
    def originator_name
      originator&.full_name || 'Deleted'
    end

    def added_to_company_message
      I18n.t('notifications.added_to_company',
             company_name: source.company&.name)
    end

    def removed_from_company_message
      I18n.t('notifications.removed_from_company',
              company_name: source.company&.name)
    end

    def added_to_tutor_contacts_message
      I18n.t('notifications.added_to_tutor_contacts',
             tutor_name: originator&.full_name)
    end

    def removed_from_tutor_contacts_message
      I18n.t('notifications.removed_from_tutor_contacts',
              tutor_name: originator&.full_name)
    end

    def added_to_group_message
      I18n.t('notifications.added_to_group.message',
              tutor_name: originator_name,
              group_name: source&.name || 'Deleted')
    end

    def removed_from_group_message
      I18n.t('notifications.removed_from_group.message',
              tutor_name: originator_name,
              group_name: source&.name || 'Deleted')
    end
end
