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
    error_logger = Logger.new("log/add_end_date_err.log")
    meetings = Meeting.where.not(recurring: nil).where(end_date: nil)
    logger.info "Was found #{meetings.count} record without end_date"
    c = 0
    meetings.each do |meeting|
      logger.info "Before: #{meeting.id}: #{meeting.start_time}-#{meeting.end_date}"
      meeting.end_date = meeting.start_time + 6.month
      begin
        meeting.save!
        logger.info "After:#{meeting.id}: #{meeting.start_time}-#{meeting.end_date}"
      rescue ActiveRecord::RecordInvalid => error
        error_logger.info  "Record with Id:#{meeting.id} not changed. #{error}"
        c += 1
      end
    end
    logger.info "Was changed #{meetings.count - c} record without end_date"
  end

  desc 'show without end_date value for recurring meetings '
  task show_without_end_date: :environment do
    logger = Logger.new("log/add_end_date.log")
    meetings = Meeting.where.not(recurring: nil).where(end_date: nil)
    logger.info "Was found #{meetings.count} record without end_date"
    meetings.each do |meeting|
      logger.info "Record without end_date:#{meeting.id}: #{meeting.start_time}-#{meeting.end_date}"
    end
  end
end