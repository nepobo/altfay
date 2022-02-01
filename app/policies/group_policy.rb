class GroupPolicy < ApplicationPolicy
  def index?
    user.tutor?
  end

  def create?
    user.tutor?
  end

  def add_members?
    record.can_be_managed_by?(user)
  end

  def update?
    record.can_be_managed_by?(user)
  end

  def destroy?
    #user.school_admin? || record.user_id == user.id
    user.school_admin? && user.company_id == record.company_id || record.user_id == user.id
  end

  def invite?
    record.can_be_managed_by?(user)
  end

  class Scope < Scope
    def resolve
      scope.all
    end
  end
end
