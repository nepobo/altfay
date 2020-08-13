class NotificationSerializer < ActiveModel::Serializer
  attributes :id, :created_at, :is_read
  
  attributes :avatar_url
  def avatar_url
    object.avatar_url
  end
  
  attributes :message
  def message
    object.message
  end
  
  attributes :date
  def date
    object.created_at.strftime("%d.%m.%Y %H:%M") 
  end  
end
