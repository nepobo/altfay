class MeetingPolicy < ApplicationPolicy
  def create?
    user.tutor?
  end
    
  class Scope < Scope
    def resolve
      scope.all
    end
  end
end
