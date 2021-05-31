class User::GroupPolicy < ApplicationPolicy
  def index?
    user.tutor?
  end
  
  def create?
    user.tutor?
  end
  
  def add_members?
    user.tutor? && !record.company_group?
  end  
  
  def update?
    user.tutor? && !record.company_group?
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
