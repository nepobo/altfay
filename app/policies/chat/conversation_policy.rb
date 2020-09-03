class Chat::ConversationPolicy < ApplicationPolicy
  attr_reader :user, :conversation
  
  def initialize(user, conversation)
    @user = user
    @conversation = conversation
  end  
  
  def create?
    user.tutor?
  end
  
  def update?
    conversation.admin == user
  end
  
  def destroy?
    conversation.admin == user
  end      
  
  class Scope < Scope
    def resolve
      scope.all
    end
  end
end
