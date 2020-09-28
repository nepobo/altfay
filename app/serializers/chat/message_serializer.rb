class Chat::MessageSerializer < ActiveModel::Serializer
  attributes :id, :body, :created_at, :chat_conversation_id
  
  belongs_to :user, serializer: UserSerializer
  has_many :attachments, serializer: Chat::MessageAttachmentSerializer
  
  attributes :created_date
  def created_date
    ApplicationController.helpers.distance_of_time_in_words(Time.now, object.created_at)
  end  
end
