require 'bbb_api'

namespace :school do
  desc "clean old recordings"
  task clean_recordings: :environment do
    school = Company.find 2
    meetings = Meeting.where(user_id: school.tutors.ids)
                      .where("created_at <= ?", Time.zone.now - 3.weeks)
    meetings.find_each do |meeting|
      record_ids = meeting.recordings.map { |r| r[:recordID] }
      meeting.delete_recording(record_ids) unless record_ids.empty?
    end                    
  end
end