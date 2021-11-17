class Companies::MeetingsController < ApplicationController
  before_action :find_company
  before_action :find_meetings, except: [:new, :create]
  before_action :find_meeting, only: [:show, :edit, :update, :destroy]
  before_action :init_possible_participants, only: [:new, :edit, :create]
      
  respond_to :html, :json, :xlsx
  
  def index
    start = params.fetch(:start_date, Time.zone.now).to_date
    @meetings = @base_meetings_scope.flat_map do |m| 
      m.calendar_events(start.beginning_of_month, start.end_of_month)
    end  
  end
  
  def show
    @meeting = @base_meetings_scope.find_by_uid params[:id]
    
    @date = if params[:date].present?
      begin
        Date.parse(params[:date])
      rescue => e
        flash[:alert] = t('.invalid_link')
        redirect_to(company_meetings_path(@company)) && return
      end
    else
      @meeting.start_time.to_date
    end
    
    @recordings = @meeting.recordings
    respond_modal_with @meeting
  end
  
  def new
    mode = @company.school? ? 'for_pupils' : 'public'
    @meeting = Meeting.new(access_mode: mode)
    @meeting.time_zone = current_user.time_zone
    respond_modal_with @meeting
  end  
  
  def create
    @meeting = Meeting.new(meeting_params)

    if @meeting.save
      flash[:success] = t('.success')
    else
      flash[:alert] = t('.error')
    end
    respond_modal_with @meeting, location: company_meetings_path(@company)
  end
  
  def edit
    respond_modal_with @meeting
  end
  
  def update
    if @meeting.update_attributes(meeting_params)
      flash[:success] = t('.success')
    else
      flash.now[:alert] = t('.error')
    end
    respond_modal_with @meeting, location: company_meetings_path(@company)
  end
  
  def destroy
    @meeting.destroy if @meeting.can_managed_by?(current_user)
  rescue => exception
    flash[:alert] = t('.error')
  ensure 
    redirect_to company_meetings_path(@company)
  end     
         
  private
  
  def meeting_params
    params.require(:meeting).permit(:name, :description, :start_time, 
                                    :time_zone, :public, :recurring, :access_mode,
                                    :user_id, :creator_id, :send_email,
                                    participant_ids: [], group_ids: [])
  end
  
  def find_company
    @company = Company.find_by_id params[:company_id]
    authorize @company, :manage? 
  end  
  
  def init_possible_participants
    @possible_participants = @company.contacts.ordered
    @groups = @company.groups.kept.ordered
    @employees = @company.tutors.ordered
  end  
    
  def find_meetings
    @base_meetings_scope = current_user.company_meetings
    
    if params[:tutor_id].present?
      @base_meetings_scope = @base_meetings_scope.owned_by([params[:tutor_id]])
    end  
  end
  
  def find_meeting
    @meeting = @base_meetings_scope.find_by_uid params[:id]
  end  
end
