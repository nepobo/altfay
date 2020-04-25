# frozen_string_literal: true

module UsersHelper
  def lesson_duration_options
    options = []
    [15, 30, 45, 60, 75, 90].each do |duration|
      title = [duration.to_s, I18n.t("settings.schedule.minutes")].join(" ")
      options << [title, duration]
    end
    options
  end
  
  def occupations(user)
    return "" if user.occupations.empty?
    return user.occupations.map { |o| o.title.downcase }.join(", ")
  end
  
  def groups_list_for(user, tutor)
    return "" unless tutor && user 
    user.tutor_groups.where(user_id: tutor.id).map(&:name).join(", ")
  end  
end
