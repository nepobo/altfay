# frozen_string_literal: true

module Chat
  class Conversation < ApplicationRecord
    enum convo_mode: [:group, :direct], _prefix: :mode
    
    has_many :conversation_participants,
      class_name: 'Chat::ConversationParticipant',
      dependent: :destroy,
      foreign_key: :chat_conversation_id
      
    has_many :conversation_groups,
      class_name: 'Chat::ConversationGroup',
      dependent: :destroy,
      foreign_key: :chat_conversation_id

    has_many :messages,
      class_name: 'Chat::Message',
      dependent: :destroy,
      foreign_key: :chat_conversation_id

    has_many :participants, through: :conversation_participants
    has_many :groups, through: :conversation_groups, class_name: 'User::Group'
    
    validates :name, presence: true
    
    scope :ordered, -> { order(:name) }
    
    def candidates
      return User.none unless admin.present?
      admin.contacts.where.not(id: participants.pluck(:user_id)).ordered
    end
    
    def admin
      conversation_participants.where(is_owner: true).first&.participant
    end
    
    def participants_size
      conversation_participants.where(is_owner: false).size
    end  
    
    def to_param
      self.id
    end  
  end
end
