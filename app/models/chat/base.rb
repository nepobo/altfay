# frozen_string_literal: true

module Chat
  class Base
    delegate :conversations, to: :owner

    def initialize(owner:)
      @owner = owner
    end

    def create_conversation(participant_id:)
      ActiveRecord::Base.transaction do
        conversation = conversations.create!

        conversation.participants << User.find(participant_id)

        conversation.save!
      end
    end

    def find_conversation(id:)
      conversations.find(id)
    end

    def remove_conversation(id:)
      find_conversation(id: id).destroy!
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
