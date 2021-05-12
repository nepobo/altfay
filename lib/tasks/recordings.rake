namespace :recordings do
  
  desc 'pull bbb recordings and save them to db'
  task initial_sync: :environment do
    logger = Logger.new("log/sync_recordings.log")
    
    User.with_role(:tutor).each do |tutor|
      recordings = tutor.authored_recordings
      next if recordings.blank?
      
      puts "Getting recordings for #{tutor.full_name}..."
      
      recordings.each do |recording|
        meeting = Meeting.where(bbb_id: recording[:meetingID]).first
        
        unless meeting
          puts "Unable to find meeting with bbb id #{recording[:meetingID]}"
          next
        end
        
        session = meeting.sessions.
                  find_or_create_by(bbb_internal_meeting_id: recording[:internalMeetingID],
                                    bbb_meeting_id: recording[:meetingID])
                                    
        if (record = Meeting::Recording.find_by(session_id: session.id)).present?
          puts "Skiping #{meeting.name} recording"
          visibility = recording[:metadata][:"gl-listed"] == "false" ? 
                       'private' : 
                       'public'
          record.update_attributes(visibility: visibility)             
          next
        end                              
        
        start_time = recording[:startTime]
        attendees = meeting.attendees
                    .where(session_id: nil)
                    .where('created_at >= ? AND created_at <= ?', start_time - 1.hour, start_time + 2.hours)
        attendees.update_all(session_id: session.id)            
        
        sorted_formats =  recording[:playbacks].sort_by! {|p| p[:type]}
        playback = sorted_formats.first
        recording_name = if recording[:metadata][:name]
          recording[:metadata][:meetingName]
        else
          recording[:name]
        end
        
        visibility = recording[:metadata][:"gl-listed"] == "false" ? 
                     'private' : 
                     'public'
                     
        valid_playbacks = sorted_formats.reject { |p| p[:type] == "statistics" }
        if valid_playbacks.empty?
          recording_length = 0
          recording_size = 0
        else  
          recording_length = valid_playbacks.first[:length]
          recording_size = valid_playbacks.first[:size]
        end        
        
        session_recording = Meeting::Recording.new(
          user_id: meeting.owner.id,
          meeting_id: meeting.id,
          session_id: session.id,
          bbb_meeting_id: session.bbb_meeting_id,
          bbb_internal_meeting_id: session.bbb_internal_meeting_id,
          bbb_recording_id: recording[:recordID],
          name: recording_name,
          url: playback[:url],
          start_time: recording[:startTime],
          end_time: recording[:endTime],
          visibility: visibility,
          length: recording_length,
          size: recording_size
        )
        
        if session_recording.save 
          puts "success #{session_recording.name}"
          session.attendees.each do |attendee|
            session_recording.recording_users.create!(user_id: attendee.user_id)
          end
        else
          puts "error #{session_recording.name}"
          puts session_recording.errors.full_messages
          logger.error "Error saving recording #{session_recording.meeting_id}"
        end    
      end
    end  
  end
  
  desc 'copy users from attendees to recording users'
  task copy_users: :environment do
    Meeting::Recording.find_each do |recording|
      next if recording.session.blank?
      next if recording.session.attendees.blank?
      
      recording.session.attendees.each do |attendee|
        recording.recording_users.create!(user_id: attendee.user_id)
      end  
    end  
  end  
  
  desc 'sync new recordings with bbb'
  task sync: :environment do
    Meeting::Session
    .where('created_at >= ? AND created_at <= ?', 
          Time.current - 2.hours, Time.current)
    .each do |session|
      next if session.recordings.any?
      
      meeting = session.meeting
      next unless meeting
      
      recordings = meeting.bbb_recordings
      next if recordings.blank?
      
      session_recordings = recordings.select do |r| 
        r[:internalMeetingID] == session.bbb_internal_meeting_id
      end
        
      session_recordings.each do |recording|
        start_time = recording[:startTime]         
        
        sorted_formats =  recording[:playbacks].sort_by! {|p| p[:type]}
        playback = sorted_formats.first
        recording_name = if recording[:metadata][:name]
          recording[:metadata][:meetingName]
        else
          recording[:name]
        end
        
        visibility = recording[:metadata][:"gl-listed"] == "false" ? 
                     'private' : 
                     'public'
                     
        valid_playbacks = sorted_formats.reject { |p| p[:type] == "statistics" }
        if valid_playbacks.empty?
          recording_length = 0
          recording_size = 0
        else  
          recording_length = valid_playbacks.first[:length]
          recording_size = valid_playbacks.first[:size]
        end        
        
        session_recording = Meeting::Recording.new(
          user_id: meeting.owner.id,
          meeting_id: meeting.id,
          session_id: session.id,
          bbb_meeting_id: session.bbb_meeting_id,
          bbb_internal_meeting_id: recording[:internalMeetingID],
          bbb_recording_id: recording[:recordID],
          name: recording_name,
          url: playback[:url],
          start_time: recording[:startTime],
          end_time: recording[:endTime],
          visibility: visibility,
          length: recording_length,
          size: recording_size
        )
        
        if session_recording.save 
          puts "success #{session_recording.name}"
          session.attendees.each do |attendee|
            session_recording.recording_users.create!(user_id: attendee.user_id)
          end
        else
          puts "error #{session_recording.name}"
          puts session_recording.errors.full_messages
          logger.error "Error saving recording #{session_recording.meeting_id}"
        end
      end  
      
    end  
  end  
end