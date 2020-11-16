class PersonalPagePolicy < ApplicationPolicy
  def update? 
    return false if user.school_tutor?
    user.tutor?
  end  
  
  class Scope < Scope
    def resolve
      scope.all
    end
  end
end
