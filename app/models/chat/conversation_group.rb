module Chat
  class ConversationGroup < ApplicationRecord
    belongs_to :conversation, class_name: 'Chat::Conversation', 
                              foreign_key: :chat_conversation_id
    
    belongs_to :group, class_name: 'Group', 
                       foreign_key: :user_group_id
    
    validates :group, uniqueness: {
      scope: :conversation,
      message: 'duplicated within conversation scope',
    }
  end
end
