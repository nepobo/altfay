class Chat::MessageAttachmentSerializer < ActiveModel::Serializer
  attributes :id, :attachment_type, :attachment_id
  
  attributes :url
  def url
    object.attachment&.url
  end
  
  attributes :name
  def name
    if object.attachment_type == 'Storage::File'
      object.attachment&.name
    else
      object.attachment&.title
    end  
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
    if object.attachment_type == 'Storage::File'
      object.attachment&.content_type == 'Storage::Video'
    else   
      object.attachment_type == 'Storage::Video'
    end   
  end
  
  attributes :deleted
  def deleted
    object.attachment.blank?
  end
  
  attributes :content_id
  def content_id
    if object.attachment_type == 'Storage::File'
      object.attachment&.content_id
    else   
      object.attachment_id
    end
  end  
end
