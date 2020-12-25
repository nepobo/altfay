class Dashboard::Users::HomeworkGroupsController < DashboardController
  before_action :find_groups
  
  layout "dashboard/application_nosidebar"
  
  def index
    authorize User::Homework, :index?
    @homeworks = current_user.homeworks
                             .includes(:homework_groups, :groups, :subject)
                             .ordered
  end
  
  private 
  
  def find_groups
    @groups = current_user.groups.ordered
  end  

end  