class Chat::ConversationSerializer < ActiveModel::Serializer
  attributes :id, :name, :convo_mode
  
  has_many :participants, serializer: UserSerializer
end
