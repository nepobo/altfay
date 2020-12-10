class Dashboard::Companies::Groups::MeetingsController < DashboardController
  before_action :find_company
  before_action :find_groups
  before_action :find_group
  #before_action :find_meeting, only: :destroy
  
  def index
    #@tutors = @group.tutors
    #@subjects = @tutors.map(&:company_subjects).flatten.uniq.sort
    find_meetings
  end
  
  def create
    date = Date.parse(params[:day])
    start_time = date + 
                 params[:hour].to_i.hours + 
                 params[:minutes].to_i.minutes
    tutor = User.with_role(:tutor).where(id: params[:tutor_id]).first
    groups = tutor.groups.where(company_group_id: @group.id)             
    @meeting = Meeting.new({
        user_id: tutor.id,
        creator_id: current_user.id,
        name: [params[:subject], @group.name].join(" - "),
        start_time: start_time,
        company_group_id: @group.id,
        time_zone: current_user.time_zone,
        access_mode: Meeting.access_modes[:for_groups],
        group_ids: groups.pluck(:id)
      })
    @meeting.recurring = recurring_rule(start_time) if params[:recurring]
    find_meetings if @meeting.save               
    respond_to do |format|
      format.js
    end
  end
  
  def destroy
    meeting = Meeting.where(company_group_id: @group.id).find params[:id]
    meeting.destroy
    find_meetings
    respond_to do |format|
      format.js
    end
  end
    
  private
  
  def find_company
    @company = Company.find params[:company_id]
  end  
  
  def find_groups
    @groups = @company.groups.ordered 
  end   
  
  def find_group
    @group = @company.groups.find params[:group_id]
  end
  
  def recurring_rule(date)
    "{\"interval\":1,\"until\":null,\"count\":null,\"validations\":{\"day\":[#{date.wday}]},\"rule_type\":\"IceCube::WeeklyRule\",\"week_start\":1}"
  end  
    
  #def find_meetings
  #  return unless current_user
  #  base_scope = Meeting.where(company_group_id: @group.id)
  #  start = params.fetch(:start_date, Time.zone.now).to_date
  #  @meetings = base_scope.flat_map{ |m| m.calendar_events(start, start + 2.weeks) }
    #@meetings = @meetings.select { |e| e.start_time && e.start_time >= Time.zone.now }
    #                                   .sort_by { |e| e.start_time }               
  #end
  
  def find_meetings
    authorize @company, :manage? 
    
    base_scope = current_user.school_meetings
                             .for_groups(@group.user_group_ids)
    start = params.fetch(:start_date, Time.zone.now).to_date
    @meetings = base_scope.flat_map{ |m| m.calendar_events(start, start + 2.weeks) }  
  end   
end
