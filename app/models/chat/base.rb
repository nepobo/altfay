# frozen_string_literal: true

module Chat
  class Base
    delegate :conversations, to: :owner

    def initialize(owner:)
      @owner = owner
    end

    def create_conversation(convo_attrs)
      ActiveRecord::Base.transaction do
        conversation = Chat::Conversation.create!(convo_attrs)
        conversation.conversation_participants.create!(user_id: owner.id, is_owner: true)
        #conversation.save!
      end
    end

    def find_conversation(id:)
      conversations.find(id)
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

    def write_message(id:, text:)
      conversation = find_conversation(id: id)

      return unless conversation

      conversation.messages.create! body: text, user: owner
    end

    def remove_message(id:)
      Message.find(id).destroy!
    end

    private

    attr_reader :owner
  end
end
