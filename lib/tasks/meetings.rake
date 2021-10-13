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

  desc 'add end_date value for recurring meetings '
  task add_end_date: :environment do
    logger = Logger.new("log/add_end_date.log")
    meetings = Meeting.where.not(recurring: {})
    meetings.each do |meeting|
      if not meeting.end_date?
        logger.info "Before: #{meeting.id}: #{meeting.start_time}-#{meeting.end_date}"
        meeting.end_date = meeting.start_time + 6.month
        if meeting.save!
          logger.info "After:#{meeting.id}: #{meeting.start_time}-#{meeting.end_date}"
        else
          logger.info  "Record with Id:#{meeting.id} not changed."
        end
      end
    end

  end
end    