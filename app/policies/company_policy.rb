class CompanyPolicy < ApplicationPolicy
  
  def manage?
    user.curated_company == record
  end
  
  class Scope < Scope
    def resolve
      scope.all
    end
  end
end
