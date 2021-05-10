namespace :meetings do
  desc 'create sessions for meetings'
  task create_sessions: :environment do
    Meeting.where(default: nil).includes(:sessions).find_each do |meeting|
      next if meeting.sessions.any?
      
      session = meeting
                .sessions
                .new(bbb_meeting_id: meeting.bbb_id)
                
      if session.save && meeting.attendees.update_all(session_id: session.id)
        puts "success #{meeting.name}"
      else
        puts session.errors.full_messages
        puts "error #{meeting.name} - #{meeting.id}"
      end       
    end
  end
end    