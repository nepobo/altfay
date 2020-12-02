class CompanyPolicy < ApplicationPolicy
  
  def manage?
    user.company == record
  end
  
  class Scope < Scope
    def resolve
      scope.all
    end
  end
end
