env :PATH, ENV['PATH']

set :output, '/opt/rails/fay/shared/log/cron_log.log'

every 2.days do 
  runner 'Invitation.prune_old_records'
end

every 15.minutes do
  runner 'User::Homework::Submission.prune_empty_records'
end

every 1.day, at: '4pm' do
  rake 'chat:send_unread_messages_emails'
end

every 1.day, at: '11pm' do
  command "backup perform -t fay_backup"
end

every 15.minutes do
  rake 'recordings:sync'
end
