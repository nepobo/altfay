class Dashboard::Users::PupilGroupsController < DashboardController
  before_action :find_groups
  before_action :find_group, only: [:show, :files]
    
  def index
    @groups = @groups.find_by_name(params[:search]) if params.key?(:search)
    @group = @groups.first
  end
  
  def show
  end
  
  private
    
    def find_groups
      @groups = current_user.tutor_groups.ordered 
    end  
  
    def find_group
      @group = current_user.tutor_groups.find params[:id]
    end 
end
