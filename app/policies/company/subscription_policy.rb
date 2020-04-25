class Company::SubscriptionPolicy < ApplicationPolicy
  def index?
    user.company_admin?
  end
  
  def create?
    false
  end
  
  def update?
    user.company_admin?
  end    
  
  class Scope < Scope
    def resolve
      scope.all
    end
  end
end
