class UserPolicy < ApplicationPolicy
  
  def create?
    user.admin? || user.school_admin?
  end  
  
  def add_to_contacts?
    return false if user.simple_user?
    true
    #user.tutor?
  end
  
  def delete_from_contacts?
    return false if user.simple_user?
    true
  end
  
  def manage_groups?
    return false if user.simple_user?
    user.tutor?
  end
  
  def update_password?
    return false if user.simple_user?
    true
  end  
  
  class Scope < Scope
    def resolve
      scope.all
    end
  end
end
