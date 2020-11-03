class User::HomeworkPolicy < ApplicationPolicy
  def index?
    false
    #user.tutor?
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
  
  class Scope < Scope
    def resolve
      scope.all
    end
  end
end