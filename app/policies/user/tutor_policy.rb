class User::TutorPolicy < ApplicationPolicy
  def index?
    user.pupil?
  end
  
  class Scope < Scope
    def resolve
      scope.all
    end
  end
end
