# frozen_string_literal: true

class Dashboard::MeetingsController < DashboardController
  include RecordingsHelper
  include ApplicationHelper
  
  respond_to :html, :json, :xlsx
  
  #skip_before_action :ensure_user_logged_in, only: [:show, :join, :logout]
  before_action :find_meeting, except: [:index, :create, :new]
  before_action :init_possible_participants, only: [:new, :edit, :create, :update]
  before_action :init_company_employees, only: [:new, :edit, :create]
  #before_action :set_time_zome, only: [:edit, :show, :update, :create]
  breadcrumb I18n.t("meeting.meetings"), :dashboard_meetings_path, except: [:index, :show]
  
  def index
    @meetings = current_user.accessible_meetings
    start = params.fetch(:start_date, Time.zone.now).to_date
    start_date = start.beginning_of_month
    end_date = start.end_of_month
    @mode = params[:mode]
    @calendar_events = @meetings.flat_map{ |e| e.calendar_events(start_date, end_date) } 
    
    @meeting = Meeting.new(access_mode: "public", send_email: true)
    @meeting.time_zone = current_user.time_zone
  end
  
  def new
    #access_mode = company_admin_interface? ? "for_pupils" : "public"
    @meeting = Meeting.new(access_mode: "public", send_email: true)
    authorize @meeting, :new?
    @meeting.time_zone = current_user.time_zone
    respond_modal_with @meeting
  end  
  
  def create
    @meeting = Meeting.new(meeting_params)
    #authorize @meeting, :create?
    #@meeting.room_settings = create_room_settings_string(room_params[:mute_on_join])

    #if @meeting.save
      #if room_params[:auto_join] == "1"
      #  start
      #else
    #    flash[:success] = I18n.t("meeting.create_meeting_success")
      #  redirect_to dashboard_meeting_path(@meeting)
      #end
    #else
    #  flash.now[:alert] = I18n.t("meeting.create_meeting_error")
      #render :new
    #end
    respond_modal_with @meeting, location: dashboard_meetings_path
  end
  
  def edit
  end 

  def show
    if current_user.blank?
      if @meeting.access_public?
        @recordings = @meeting.public_recordings  
        render :join, layout: "login"
        return
      else 
        redirect_to(dashboard_login_path) && return
      end    
    end
    
    unless @meeting.accessible_for?(current_user)
      flash[:alert] = I18n.t("meeting.you_dont_have_access")
      redirect_to dashboard_meetings_path
      return
    end  
    
    @is_running = @meeting.running?
    @date = params[:date]
    @mode = params[:mode]
    if @meeting.can_managed_by?(current_user)
      @recordings = @meeting.recordings.each { |rec| rec[:isAdmin] = true }
    else 
      @recordings = @meeting.public_recordings  
      render :join
    end  
  end
  
  def details
  end  

  def update
    if @meeting.update_attributes(meeting_params)
      flash[:success] = I18n.t("meeting.update_meeting_success")
      redirect_to dashboard_meeting_path(@meeting)
    else
      flash.now[:alert] = I18n.t("meeting.update_meeting_error")
      render :edit 
    end
  end
  
  def rename_recording
    if params[:setting] == "rename_recording"
      @meeting.update_recording(params[:record_id], "meta_name" => params[:record_name])
    end

    if request.referrer
      redirect_to request.referrer
    else
      redirect_to dashboard_meeting_path(@meeting)
    end
  end

  def join
    if current_user.blank? && !@meeting.access_public?
      redirect_to dashboard_login_path && return 
    end
    
    opts = default_meeting_options
    
    @join_name = if current_user
      current_user.full_name
    else 
      params[:meeting][:join_name]  
    end
    
    unless @join_name
      flash[:alert] = I18n.t("meeting.please_write_your_name")
      redirect_to dashboard_meeting_path(@meeting) 
      return
    end  
    
    if current_user && !@meeting.owned_by?(current_user)
      @meeting.owner.add_subscriber(current_user)
    end

    if @meeting.running? || (current_user && @meeting.owned_by?(current_user))
      # Determine if the user needs to join as a moderator.
      opts[:user_is_moderator] = @meeting.owned_by?(current_user)

      # Check if the user has specified which client to use
      settings = JSON.parse(@meeting[:settings])
      opts[:join_via_html5] = true
      
      #send_by_email_browser_information
      
      @meeting.add_attendee(current_user) if current_user

      redirect_to @meeting.join_path(@join_name, opts, current_user&.uid)
    else
      # They need to wait until the meeting begins.
      render :wait
    end
  end

  def destroy
    @meeting.destroy if @meeting.can_managed_by?(current_user)
    redirect_to dashboard_meetings_path
  end

  def start
    # Join the user in and start the meeting.
    opts = default_meeting_options
    opts[:user_is_moderator] = true

    # Include the user's choices for the meeting settings
    settings = JSON.parse(@meeting[:settings])
    opts[:mute_on_start] = settings["muteOnStart"] if settings["muteOnStart"]
    
    begin
      redirect_to @meeting.join_path(current_user.full_name, opts, current_user.uid)
    rescue BigBlueButton::BigBlueButtonException => exc
      redirect_to dashboard_meeting_path(@meeting), alert: I18n.t(exc.key.to_s.underscore, default: I18n.t("bigbluebutton_exception"))
    end

    # Notify users that the room has started.
    # Delay 5 seconds to allow for server start, although the request will retry until it succeeds.
    NotifyUserWaitingJob.set(wait: 5.seconds).perform_later(@meeting)
  end

  def logout
    # Redirect the correct page.
    url = if current_user && current_user.pupil?
      dashboard_meetings_path
    else
      dashboard_meeting_path(@meeting)
    end    
    redirect_to url
  end
  
  def notify
    flash[:success] = I18n.t("meeting.notifications_were_successfully_sent")
    @meeting.send_new_meeting_notifications
    redirect_back(fallback_location: dashboard_root_path)
  end
  
  def export_attendees
    @attendees = @meeting.grouped_attendees
    respond_to do |format|
      format.xlsx {
        response.headers[
          'Content-Disposition'
        ] = "attachment; filename=#{I18n.t('meeting.attendees')}.xlsx"
      }
    format.html { redirect_to dashboard_meeting_path(@meeting) }
    end
  end  

  private
  
    def send_by_email_browser_information
      browser_name = [browser.name, browser.full_version].join('. ')
      flatform = [browser.platform.name, browser.platform.version].join('. ')
      BrowserDetectMailer.join_meeting_email(current_user, @meeting.owner, browser_name, flatform).deliver_now
    rescue => e
      logger.error e
    end  

    def create_room_settings_string(mute_res)
      room_settings = {}
      room_settings["muteOnStart"] = mute_res == "1" ? true : false
      room_settings["joinViaHtml5"] = true
      room_settings.to_json
    end

    def meeting_params
      params.require(:meeting).permit(:name, :description, :start_time, 
                                      :time_zone, :public, :recurring, :access_mode,
                                      :user_id, :creator_id, :send_email,
                                      participant_ids: [], group_ids: [])
    end
    
    #def set_time_zome
    #  Time.zone = if @meeting.can_managed_by?(current_user)
    #    @meeting.time_zone || current_user.time_zone
    #  else
    #    current_user.time_zone
    #  end     
    #end  
    
    def init_possible_participants
      @possible_participants = if company_admin_interface?
        current_user.curated_company.users_and_pupils.ordered
      else 
        current_user.pupils.ordered
      end  
    end
    
    def init_company_employees
      @employees = if company_admin_interface?
        current_user.curated_company.users.ordered
      else 
        User.none
      end    
    end  

    def find_meeting
      @meeting = Meeting.find_by!(uid: params[:meeting_uid])
    end
end
