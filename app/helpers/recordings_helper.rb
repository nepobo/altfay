# frozen_string_literal: true

module RecordingsHelper
  # Helper for converting BigBlueButton dates into the desired format.
  def recording_date(date)
    l(date, format: :long)#.strftime("%B #{date.day.ordinalize}, %Y.")
  end

  # Helper for converting BigBlueButton dates into a nice length string.
  def recording_length(playbacks)
    # Stats format currently doesn't support length.
    valid_playbacks = playbacks.reject { |p| p[:type] == "statistics" }
    return "0 #{I18n.t("recording.minutes")}" if valid_playbacks.empty?

    len = valid_playbacks.first[:length]
    if len > 60
      "#{(len / 60).to_i} #{I18n.t("recording.hours")} #{len % 60} #{I18n.t("recording.minutes")}"
    elsif len == 0
      "< 1 #{I18n.t("recording.minutes")}"
    else
      "#{len} #{I18n.t("recording.minutes")}"
    end
  end

  # Prevents single images from erroring when not passed as an array.
  def safe_recording_images(images)
    Array.wrap(images)
  end

  def meeting_uid_from_bbb(bbb_id)
    Meeting.find_by(bbb_id: bbb_id)&.uid#[:uid]
  end
  
  def recording_url(url)
    if url.include?('online.altfay.com')
      url.gsub('online.altfay.com', 'meeting.altfay.com')
    elsif url.include?('conference.altfay.com')
      url.gsub('conference.altfay.com', 'meeting.altfay.com')
    else
      url    
    end
  end  
end
