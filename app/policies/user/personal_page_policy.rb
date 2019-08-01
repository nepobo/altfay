class User::PersonalPagePolicy < ApplicationPolicy
  def update? 
    user.tutor?
  end  
  
  class Scope < Scope
    def resolve
      scope.all
    end
  end
end
