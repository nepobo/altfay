class Dashboard::Users::PupilGroupsController < DashboardController
  before_action :find_groups
  before_action :find_group, only: [:show, :files, :join_meeting]
    
  def index
    @groups = @groups.with_name(params[:search]) if params.key?(:search)
    @group = @groups.first
  end
  
  def show
  end
  
  def join_meeting
    @meeting = @group.meeting
    
    unless @meeting
      flash[:alert] = "Unable to find meeting"
      redirect_to dashboard_pupil_group_path(@group)
    end  
       
    opts = default_meeting_options    
    @join_name = current_user.full_name

    if @meeting.running? || @meeting.owned_by?(current_user)
      opts[:user_is_moderator] = @meeting.owned_by?(current_user)
      settings = JSON.parse(@meeting[:settings])
      opts[:join_via_html5] = true
      @meeting.add_attendee(current_user)
      redirect_to @meeting.join_path(@join_name, opts, current_user.uid)
    else
      # They need to wait until the meeting begins.
      render :wait_meeting
    end
  end
  
  private
    
    def find_groups
      @groups = current_user.tutor_groups.ordered 
    end  
  
    def find_group
      @group = current_user.tutor_groups.find params[:id]
    end 
end
