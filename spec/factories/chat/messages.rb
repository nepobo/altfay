FactoryBot.define do
  factory :chat_message, class: 'Chat::Message' do
    chat_conversation { nil }
    user { nil }
    body { "MyText" }
  end
end
