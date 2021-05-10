# frozen_string_literal: true

module RecordingsHelper
  def recording_date(date)
    l(date, format: :long)
  end

  def recording_length(length)
    if length > 60
      "#{(length / 60).to_i} #{I18n.t("hours")} #{length % 60} #{I18n.t("minutes")}"
    elsif length == 0
      "< 1 #{I18n.t("minutes")}"
    else
      "#{length} #{I18n.t("minutes")}"
    end
  end

  # Prevents single images from erroring when not passed as an array.
  def safe_recording_images(images)
    Array.wrap(images)
  end

  def meeting_uid_from_bbb(bbb_id)
    Meeting.find_by(bbb_id: bbb_id)&.uid#[:uid]
  end
  
  def recording_bbb_url(url)
    url.strip!
    if url.include?('online.altfay.com')
      url.gsub('online.altfay.com', 'meeting.altfay.com')
    elsif url.include?('conference.altfay.com')
      url.gsub('conference.altfay.com', 'meeting.altfay.com')
    else
      url    
    end
  end  
end
