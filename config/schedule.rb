env :PATH, ENV['PATH']

set :output, './log/cron_log.log'

every 2.days do 
  runner 'Invitation.prune_old_records'
end

every 15.minutes do
  runner 'User::Homework::Submission.prune_empty_records'
end

every 1.day, at: ['8.00 pm', '16:00 pm'] do
  rake 'chat:send_unread_messages_emails'
end
