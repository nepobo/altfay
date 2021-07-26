class HomeworkPolicy < ApplicationPolicy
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
    user.tutor?
  end

  def show_menu_link_for_tutor?
    user.tutor?
  end  

  def show_menu_link_for_pupil?
    true
  end      

  class Scope < Scope
    def resolve
      scope.all
    end
  end
end