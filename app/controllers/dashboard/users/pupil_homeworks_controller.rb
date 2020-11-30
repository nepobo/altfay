class Dashboard::Users::PupilHomeworksController < DashboardController
  before_action :find_homeworks
    
  respond_to :html, :json
  
  def index
    @homework = @homeworks.first
  end
    
  def show
    @homework = @base_scope.find params[:id]
  end
  
  def change_displaying_status
    session[:homeworks_status] = params[:status]
    redirect_to dashboard_pupil_homeworks_path
  end  
         
  private
    
    def find_homeworks
      @status = session[:homeworks_status] 
      
      @base_scope = User::Homework.assigned_to(current_user).distinct
      @homeworks = if (@status == 'accepted')
        @base_scope.accepted_for_pupil(pupil: current_user)
      elsif @status == 'not_accepted'
        @base_scope.not_accepted_for_pupil(pupil: current_user)
      else
        @base_scope
      end    
      @homeworks = @homeworks.with_title(params[:search]) if params.key?(:search)
      @homeworks = @homeworks.ordered
      #@homeworks = @homeworks.ordered_by_status
    end  
end