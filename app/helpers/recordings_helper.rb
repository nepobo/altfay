# frozen_string_literal: true

module RecordingsHelper
  # Helper for converting BigBlueButton dates into the desired format.
  def recording_date(date)
    date.strftime("%B #{date.day.ordinalize}, %Y.")
  end

  # Helper for converting BigBlueButton dates into a nice length string.
  def recording_length(playbacks)
    # Stats format currently doesn't support length.
    valid_playbacks = playbacks.reject { |p| p[:type] == "statistics" }
    return "0 min" if valid_playbacks.empty?

    len = valid_playbacks.first[:length]
    if len > 60
      "#{(len / 60).to_i} hrs #{len % 60} mins"
    elsif len == 0
      "< 1 min"
    else
      "#{len} min"
    end
  end

  # Prevents single images from erroring when not passed as an array.
  def safe_recording_images(images)
    Array.wrap(images)
  end

  def meeting_uid_from_bbb(bbb_id)
    Meeting.find_by(bbb_id: bbb_id)[:uid]
  end
end
