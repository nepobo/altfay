class InvitationPolicy < ApplicationPolicy
  def index?
    user.tutor?
  end
  
  def create?
    user.tutor?
  end
  
  def update?
    user.tutor? && record.tutor == user
  end
  
  def destroy?
    user.tutor? && record.tutor == user
  end      
  
  class Scope < Scope
    def resolve
      scope.all
    end
  end
end
