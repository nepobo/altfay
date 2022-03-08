class MeetingPolicy < ApplicationPolicy
  def create?
    user.school_tutor?
  end

  class Scope < Scope
    def resolve
      scope.all
    end
  end
end
