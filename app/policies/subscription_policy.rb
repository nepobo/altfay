class SubscriptionPolicy < ApplicationPolicy
  def index?
    user.tutor?
  end
  
  def add_contacts?
    return false if user.simple_user?
    true
    #user.tutor?
  end  
  
  class Scope < Scope
    def resolve
      scope.all
    end
  end
end
