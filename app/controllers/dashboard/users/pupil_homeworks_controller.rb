class Dashboard::Users::PupilHomeworksController < DashboardController
  before_action :find_homeworks
    
  layout 'dashboard/application_nosidebar'  
    
  respond_to :html, :json
  
  def index
    @subjects = @homeworks.map(&:subject)
                          .uniq
                          .compact
                          .sort_by { |sub| sub.title&.strip }
    @homeworks = @homeworks.ordered
    @filtered_homeworks = if params[:status] == 'accepted'
      @homeworks.accepted_for(current_user)
    elsif params[:status] == 'processing'
      @homeworks.processing_for(current_user)
    else
      @homeworks.active_for(current_user)
    end 
  end
  
  def subject
    @subject = Company::Subject.find_by_id(params[:subject_id])
    @homeworks = @homeworks.for_subject(@subject)
                           .includes(:user)
                           .ordered
    @filtered_homeworks = if params[:status] == 'accepted'
      @homeworks.accepted_for(current_user)
    elsif params[:status] == 'processing'
      @homeworks.processing_for(current_user)
    else
      @homeworks.active_for(current_user)
    end                              
  end  
    
  def show
    @homework = @homeworks.find params[:id]
    begin 
      @meeting_recordings = @homework.meeting&.recordings
    rescue
      @meeting_recordings = []
    end 
  end
  
  def change_displaying_status
    session[:homeworks_status] = params[:status]
    redirect_to dashboard_pupil_homeworks_path
  end  
         
  private
    
    def find_homeworks
      @homeworks = User::Homework.assigned_to(current_user)
                                 .includes(:subject)
                                 .distinct
    end  
end