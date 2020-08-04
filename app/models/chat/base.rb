# frozen_string_literal: true

module Chat
  class Base
    delegate :conversations, to: :user

    def initialize(user:)
      @user = user
    end

    def create_conversation(convo_attrs)
      ActiveRecord::Base.transaction do
        conversation = Chat::Conversation.create!(convo_attrs)
        conversation.conversation_participants.create!(user_id: user.id, is_owner: true)
      end
    end
    
    def find_or_create_direct_conversation(user_id:)
      conversation = user.conversations
                         .includes(:conversation_participants)
                         .find { |c| c.conversation_participants.pluck(:user_id).sort == [user.id, user_id.to_i].sort}        
      return conversation if conversation                                           
      
      ActiveRecord::Base.transaction do
        participant = User.find user_id
        conversation = Chat::Conversation.create!(name: participant.full_name,
                                                  convo_mode: 'direct')
        conversation.conversation_participants.create!(user_id: user.id, is_owner: true)
        conversation.conversation_participants.create!(user_id: participant.id)
        conversation
      end
    end  

    def find_conversation(id:)
      Chat::Conversation.available_for(user).find id
    end

    def remove_conversation(id:)
      find_conversation(id: id).destroy!
    end

    def add_participants(id:, participant_ids:)
      conversation = find_conversation(id: id)

      return unless conversation
      
      participant_ids.each do |participant_id|
        conversation.participants << User.find(participant_id)
      end  

      conversation.save!
    end  

    def add_to_conversation(id:, participant_id:)
      conversation = find_conversation(id: id)

      return unless conversation

      conversation.participants << User.find(participant_id)

      conversation.save!
    end

    def remove_from_conversation(id:, participant_id:)
      conversation = find_conversation(id: id)

      return unless conversation

      conversation.participants.delete User.find(participant_id)

      conversation.save!
    end
    
    def add_group_to_conversation(id:, group_id:)
      conversation = find_conversation(id: id)

      return unless conversation

      conversation.groups << User::Group.find(group_id)

      conversation.save!
    end
    
    def add_groups(id:, group_ids:)
      conversation = find_conversation(id: id)

      return unless conversation
      
      group_ids.each do |group_id|
        conversation.groups << User::Group.find(group_id)
      end  

      conversation.save!
    end
    
    def remove_group_from_conversation(id:, group_id:)
      conversation = find_conversation(id: id)

      return unless conversation

      conversation.groups.delete User::Group.find(group_id)

      conversation.save!
    end

    def write_message(id:, text:)
      conversation = find_conversation(id: id)

      return unless conversation

      conversation.messages.create! body: text, user: user
    end
    
    def add_documents_to_conversation(id:, document_ids:)
      conversation = find_conversation(id: id)
      
      return unless conversation
      
      message = conversation.messages.new(body: "attachment", user: user)
      
      if message.save 
        document_ids.each do |document_id|
          message.attachments.create(attachment_id: document_id, 
                                     attachment_type: "User::Document")
        end
      end    
    end
      
    def add_videos_to_conversation(id:, video_ids:)
      conversation = find_conversation(id: id)
      
      return unless conversation
      
      message = conversation.messages.new(body: "attachment", user: user)
      
      if message.save 
        video_ids.each do |video_id|
          message.attachments.create(attachment_id: video_id, 
                                     attachment_type: "User::Video")
        end
      end    
    end

    def remove_message(id:)
      Message.find(id).destroy!
    end

    private

    attr_reader :user
  end
end
