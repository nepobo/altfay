class CompanyPolicy < ApplicationPolicy

  def manage?
    user.company == record && user.company_admin?
  end

  class Scope < Scope
    def resolve
      scope.all
    end
  end
end
