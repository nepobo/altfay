FactoryBot.define do
  factory :chat_conversation_participant, class: 'Chat::ConversationParticipant' do
    chat_conversation { nil }
    user { nil }
  end
end
