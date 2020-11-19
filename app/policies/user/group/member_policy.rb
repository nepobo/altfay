class User::Group::MemberPolicy < ApplicationPolicy
  def index?
    user.tutor?
  end
  
  def create?
    user.tutor?
  end
  
  def update?
    user.tutor?
  end
  
  def destroy?
    user.tutor?
  end 
  
  def export?
    user.tutor?
  end     
  
  class Scope < Scope
    def resolve
      scope.all
    end
  end
end
