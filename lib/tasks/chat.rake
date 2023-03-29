namespace :chat do
  desc "send unread messages email notifications"
  task send_unread_messages_emails: :environment do
    users = Chat::ConversationParticipant
             .includes(:participant)
             .where('unread_messages_size > 0 AND online IS FALSE')
             .group_by { |cp| cp.participant }
    users.each do |user, conversations|
      next if user.email.blank?
      next if user.email_notifs_disabled
      unread_messages_size = conversations.map { |c| c.unread_messages_size }.sum
      next if unread_messages_size.zero?
      new_mesages_size = 0
      conversations.each do |c|
        new_mesages_size += c.conversation.messages.where('created_at > ?',  Time.now - 2.day).count
        break if new_mesages_size > 0
      end
      unless new_mesages_size.zero?
        UserMailer.unread_chat_messages_email(user, unread_messages_size)
                  .deliver_now
        sleep 10          
      end          
    end           
  end
end