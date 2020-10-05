# frozen_string_literal: true

module APIConcern
  extend ActiveSupport::Concern

  # Format recordings to match their current use in the app
  def format_recordings(api_res, meetings=[])
    api_res[:recordings].each do |r|
      next if r.key?(:error)
      if meetings.any?
        meeting = meetings.find { |m| m.bbb_id == r[:meetingID] }
        r[:tutor_name] = meeting.owner.full_name if meeting
        r[:tutor_id] = meeting.owner.id if meeting
      end
      # Format playbacks in a more pleasant way.
      r[:playbacks] = if !r[:playback] || !r[:playback][:format]
        []
      elsif r[:playback][:format].is_a?(Array)
        r[:playback][:format]
      else
        [r[:playback][:format]]
      end
      r.delete(:playback)
    end

    api_res[:recordings].sort_by { |rec| rec[:endTime] }.reverse
  end
end
