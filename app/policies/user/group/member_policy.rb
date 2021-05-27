class User::Group::MemberPolicy < ApplicationPolicy
  def index?
    user.tutor?
  end
  
  def create?
    user.tutor?
  end
  
  def update?
    user.tutor?
  end
  
  def destroy?
    user.tutor? && !record.group.company_group?
  end 
  
  def export?
    user.tutor?
  end
  
  def invite?
    return false if user.school_tutor? && 
                    user.company.use_simple_login
    user.tutor?
  end       
  
  class Scope < Scope
    def resolve
      scope.all
    end
  end
end
