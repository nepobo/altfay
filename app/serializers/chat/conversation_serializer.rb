class Chat::ConversationSerializer < ActiveModel::Serializer
  attributes :id, :name, :convo_mode, :participants_size, :support
  
  has_many :participants, serializer: UserSerializer
  has_many :groups, serializer: User::GroupSerializer
  
  def participants_size
    object.all_participants.size
  end  
end
