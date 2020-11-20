class UserSerializer < ActiveModel::Serializer
  attributes :id, :uid, :first_name, :last_name, :avatar_url, 
             :avatar_present, :full_name, :school_member
  
  def avatar_url
    object.avatar&.url
  end
  
  def avatar_present
    object.avatar.present?
  end
  
  def full_name
    object.full_name
  end
  
  def school_member
    object.school_pupil?
  end       
end
