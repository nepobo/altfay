class Chat::MessageAttachmentSerializer < ActiveModel::Serializer
  attributes :id, :attachment_type
  
  attributes :url
  def url
    object.attachment.url
  end
  
  attributes :name
  def name
    object.attachment.title
  end
  
  attributes :image_url
  def image_url
    object.attachment.image_url
  end      
end
