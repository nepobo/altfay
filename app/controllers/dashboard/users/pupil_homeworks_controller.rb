class Dashboard::Users::PupilHomeworksController < DashboardController
  before_action :find_homeworks
  before_action :find_homework, only: [:show, :edit, :update, :destroy]
    
  respond_to :html, :json
  
  def index
    @homeworks = @homeworks.with_title(params[:search]) if params.key?(:search)
    @homework = @homeworks.first
  end
    
  def show
  end  
         
  private
    
    def find_homeworks
      @homeworks = User::Homework.assigned_to(current_user)
    end  
  
    def find_homework
      @homework = @homeworks.find params[:id]
    end
end