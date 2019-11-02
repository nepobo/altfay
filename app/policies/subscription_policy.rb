class SubscriptionPolicy < ApplicationPolicy
  def index?
    user.tutor?
  end
  
  class Scope < Scope
    def resolve
      scope.all
    end
  end
end
