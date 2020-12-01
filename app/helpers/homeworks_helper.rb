module HomeworksHelper
  
  def homework_groups(homework)
    if homework.groups.any? 
      homework.groups.map(&:name).join(", ")
    else
      I18n.t("homework.all_groups")  
    end    
  end
  
  def homework_groups_size_s(homework)
    if homework.groups.blank?
      I18n.t("homework.all_groups")
    elsif homework.groups.size == 1
      homework.groups.first&.name
    else
     I18n.t("group", count: homework.groups.size) 
    end    
  end
  
  def homework_created_date(homework)
    homework.created_at.strftime("%d.%m.%Y")
  end 
  
  def homework_status_badge_class(homework, user)
    return "badge-info" if homework.status_for(user) == "processing"
    return "badge-success" if homework.status_for(user) == "accepted"
    return "badge-danger" if homework.status_for(user) == "rejected"
    "badge-primary"
  end 
  
end  
