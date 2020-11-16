class User::Group::MemberPolicy < ApplicationPolicy
  def index?
    user.tutor?
  end
  
  def create?
    return false if user.school_tutor?
    user.tutor?
  end
  
  def update?
    return false if user.school_tutor?
    user.tutor?
  end
  
  def destroy?
    return false if user.school_tutor?
    user.tutor?
  end 
  
  def export?
    return false if user.school_tutor?
    user.tutor?
  end     
  
  class Scope < Scope
    def resolve
      scope.all
    end
  end
end
