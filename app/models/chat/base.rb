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
        conversation
      end
    end
    
    def find_or_create_direct_conversation(user_id:)
      conversation = user.conversations
                         .mode_direct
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
    
    def find_or_create_support_conversation
      conversation = user.conversations
                         .mode_group
                         .where(support: true)
                         .first        
      return conversation if conversation                                           
      
      ActiveRecord::Base.transaction do
        admins = User.with_role(:admin)
        default_admin = admins.first
        convo_name = [I18n.t("tech_support"), user.full_name].join(" - ")
        conversation = Chat::Conversation.create!(name: convo_name,
                                                  convo_mode: 'group',
                                                  support: true)
        conversation.conversation_participants.create!(user_id: user.id, is_owner: true)
        admins.each do |admin|
          conversation.conversation_participants.create!(user_id: admin.id)
        end
        default_admin.chat.write_message(id: conversation.id, 
                                         text: I18n.t("chat.conversation.default_support_convo_message"))  
        conversation
      end
    end

    def find_conversation(id:)
      Chat::Conversation.available_for(user).find_by_id id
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
    
    def remove_participants(id:, participant_ids:)
      conversation = find_conversation(id: id)

      return unless conversation
      
      participant_ids.each do |participant_id|
        conversation.participants.delete User.find(participant_id)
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
    
    def exit_from_conversation(id:)
      conversation = find_conversation(id: id)
      
      return unless conversation
      
      if conversation.mode_group? 
        if conversation.admin == @user
          conversation.destroy!
        else
          conversation.participants.delete User.find(@user.id)
        end      
      else
        participant = conversation.conversation_participants
                                  .where(user_id: @user.id)
                                  .first
        participant.discard!
        conversation.destroy if conversation.conversation_participants.kept.blank?
      end    
    end  
    
    def add_group_to_conversation(id:, group_id:)
      conversation = find_conversation(id: id)

      return unless conversation
      
      group = User::Group.find(group_id)
      
      conversation.groups << group
      
      group.users.each do |user|
        conversation.participants << user
      end 

      conversation.save!
    end
    
    def add_groups(id:, group_ids:)
      conversation = find_conversation(id: id)

      return unless conversation
      
      group_ids.each do |group_id|
        group = User::Group.find group_id
        
        conversation.groups << group unless conversation.groups.include?(group)
        
        group.users.each do |user|
          unless conversation.participants.include?(user)
            conversation.participants << user 
          end  
        end 
      end  

      conversation.save!
    end
    
    def remove_group_from_conversation(id:, group_id:)
      conversation = find_conversation(id: id)

      return unless conversation

      group = User::Group.find(group_id)
      
      group.users.each do |user|
        conversation.participants.delete user
      end
      
      conversation.groups.delete group

      conversation.save!
    end
    
    def write_message(id:, text:)
      conversation = find_conversation(id: id)

      return unless conversation

      conversation.messages.create! body: text, user: user
    end
    
    def add_files_to_conversation(id:, file_ids:)
      conversation = find_conversation(id: id)
      
      return unless conversation
      
      message = conversation.messages.new(user: user)
      
      files = user.files.find_by_id file_ids
      
      if message.save 
        files.each do |file|
          message.attachments.create(attachment_id: file.content.id, 
                                     attachment_type: file.content.class.name)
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
