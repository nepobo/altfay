module Chat
  class Conversation < ApplicationRecord
    enum convo_mode: [:group, :direct], _prefix: :mode
    
    has_one :folder, class_name: 'Storage::Folder',
                     foreign_key: :chat_conversation_id,
                     dependent: :nullify
      
    has_one :meeting, foreign_key: :chat_conversation_id,
                      dependent: :destroy  
    
    has_many :conversation_participants,
      class_name: 'Chat::ConversationParticipant',
      foreign_key: :chat_conversation_id,
      dependent: :destroy
      
    has_many :conversation_groups,
      class_name: 'Chat::ConversationGroup',
      foreign_key: :chat_conversation_id,
      dependent: :destroy

    has_many :messages,
      class_name: 'Chat::Message',
      foreign_key: :chat_conversation_id,
      dependent: :destroy

    has_many :participants, through: :conversation_participants
    has_many :groups, through: :conversation_groups, class_name: 'Group'
    
    validates :name, presence: true
    
    #scope :ordered, -> { includes(:messages)
    #                     .order("chat_messages.created_at DESC,
    #                             chat_conversations.name") }
        
    def self.available_for(user)
      return none unless user
      joins(:conversation_participants)
      .includes(:conversation_participants, :messages)
      .where(chat_conversation_participants: { user_id: user.id, discarded_at: nil })
      .order('chat_conversation_participants.favorite DESC,
              chat_messages.created_at DESC,
              chat_conversations.name')
    end
    
    def self.with_name(search:, user:)
      select { |conv| conv.name_for(user).downcase.include?(search.downcase) }
    end
    
    def candidates
      return User.none unless admin.present?
      admin.contacts
           .where
           .not(id: conversation_participants.pluck(:user_id))
           .ordered
    end
    
    def candidate_groups
      return Group.none unless admin.present?
      admin.all_groups
           .where
           .not(id: conversation_groups.pluck(:user_group_id))
           .ordered
    end
    
    def admin
      conversation_participants.where(is_owner: true).first&.participant
    end
    
    def all_participants
      user_ids = conversation_participants.where(is_owner: false)
                                          .pluck(:user_id)
      User.where(id: user_ids)          
    end
    
    def offline_participants
      User.where(id: conversation_participants.offline.pluck(:user_id))
    end    
    
    def name_for(user)
      return self.name if mode_group?
      interlocutor = participants.where.not(id: user.id).first
      interlocutor.present? ? interlocutor.full_name : self.name
    end
    
    def interlocutor_for(user)
      participants.where.not(id: user.id).first
    end
    
    def update_online_status_for_user(user:, online:)
      participant = conversation_participants.where(user_id: user.id).first
      participant.update_attributes(online: online)
    end
    
    def reset_unread_messages_size(user:)
      participant = conversation_participants.where(user_id: user.id).first
      participant.update_attributes(unread_messages_size: 0)
    end 
    
    def unread_messages_size(user:)
      participant = conversation_participants.where(user_id: user.id).first
      participant.unread_messages_size
    end
    
    def set_last_visited_date(user:)
      participant = conversation_participants.where(user_id: user.id).first
      participant.update_attributes(last_visited_at: Time.current)
    end
    
    def add_meeting(user:)
      return unless user.tutor?
      Meeting.create({chat_conversation_id: self.id,
                      name: self.name, 
                      user_id: user.id,
                      time_zone: user.time_zone,
                      access_mode: Meeting.access_modes[:public]})                    
    end
    
    def favorited_by?(user)
      conversation_participants.where(user_id: user.id).first&.favorite
    end
    
    def undiscard_all_participants
      conversation_participants.each { |p| p.undiscard } 
    end    
  end
end
