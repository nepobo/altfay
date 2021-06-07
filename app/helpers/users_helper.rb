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
    tutor_groups = user.tutor_groups.where(user_id: tutor.id)
    company_groups = user.company_groups.where(company_id: tutor.company_id)
    (tutor_groups + company_groups).flatten.map(&:name).join(", ")
  rescue => e 
    ""  
  end
  
  def user_avatar(user:, size:, show_online_status: true)
    avatar = if user.tutor?
      user.avatar.present? ? user.avatar : user.page&.user_avatar
    else
      user.avatar
    end    
    content_tag(:div, class: "avatar avatar-#{size} #{user.online? && show_online_status ? 'avatar-online' : ''}") do
      if avatar.present? 
        content_tag(:img, nil, src: avatar.url, 
                    class: "rounded-circle"
                    )  
      else 
        content_tag(:span, user.first_name.first&.capitalize, 
                    class: "avatar-initial rounded-circle"
                    )  
      end           
    end
  end 
  
  def percentage_of_used_space_storage(user:)
    used_space_in_gib = user.used_storage_space.to_f / 1000000000 
    (used_space_in_gib / user.file_storage_limit * 100).round(0) 
  end     
end
