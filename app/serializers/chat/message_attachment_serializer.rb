class Chat::MessageAttachmentSerializer < ActiveModel::Serializer
  attributes :id, :attachment_type, :attachment_id
  
  attributes :url
  def url
    object.attachment&.url
  end
  
  attributes :name
  def name
    object.attachment&.title
  end
  
  attributes :image_url
  def image_url
    object.attachment&.image_url
  end
  
  attributes :icon
  def icon
    FileTypeIcon.for_file_type(object.attachment&.file_type)
  end
  
  attributes :icon_color
  def icon_color
    FileTypeIcon.color(object.attachment&.file_type)
  end
  
  attributes :is_video
  def is_video
    object.attachment_type == "User::Video"
  end
  
  attributes :deleted
  def deleted
    object.attachment.blank?
  end  
end
