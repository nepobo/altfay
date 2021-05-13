class Chat::ConversationSerializer < ActiveModel::Serializer
  attributes :id, :name, :convo_mode, :participants_size, :support
  
  has_many :participants, serializer: UserSerializer
  has_many :groups, serializer: User::GroupSerializer
  
  def participants_size
    object.all_participants.size
  end
  
  attributes :favorited_by
  def favorited_by
    object.conversation_participants
          .where(favorite: true)
          .map(&:user_id)
  end
  
  attributes :admin_id
  def admin_id
    object.admin&.id
  end
  
  attributes :admin_is_tutor
  def admin_is_tutor
    object.admin&.tutor?
  end 
end
