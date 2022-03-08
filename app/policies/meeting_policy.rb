class MeetingPolicy < ApplicationPolicy
  def create?
    user.tutor? && user.company_id != nil
  end

  class Scope < Scope
    def resolve
      scope.all
    end
  end
end
