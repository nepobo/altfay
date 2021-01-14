# frozen_string_literal: true

class Dashboard::MeetingsController < DashboardController
  include RecordingsHelper
  include ApplicationHelper
  
  respond_to :html, :json, :xlsx
  
  skip_before_action :ensure_user_logged_in, only: [:show, 
                                                    :join, 
                                                    :join_lesson, 
                                                    :logout,
                                                    :register]
  before_action :find_meetings, only: [:index, :show, :join]
  before_action :find_meeting, except: [:index, :create, :new]
  before_action :init_possible_participants, only: [:new, 
                                                    :edit, 
                                                    :create, 
                                                    :update]
  before_action :init_company_employees, only: [:new, :edit, :create]
  
  def index
  end
  
  def new
    access_mode = current_user.school_tutor? ? "for_groups" : "public"
    @meeting = Meeting.new(access_mode: access_mode, send_email: true)
    authorize @meeting, :new?
    @meeting.time_zone = current_user.time_zone
    respond_modal_with @meeting
  end  
  
  def create
    @meeting = Meeting.new(meeting_params)
    authorize @meeting, :create?

    if @meeting.save
      flash[:success] = I18n.t("meeting.create_meeting_success")
    else
      flash[:alert] = I18n.t("meeting.create_meeting_error")
    end
    respond_modal_with @meeting, location: dashboard_meetings_path
  end
  
  def edit
    respond_modal_with @meeting
  end 

  def show
    if current_user.blank?
      if @meeting.access_public?
        render :join_public, layout: 'login'
        return
      elsif @meeting.access_registration?
        render :meeting_registration_form_public, layout: 'login'
        return  
      else 
        redirect_to(dashboard_login_path) && return
      end    
    end
    
    if @meeting.access_registration? &&
      !@meeting.participants.exists?(id: current_user.id)
        render :meeting_registration_form
        return 
    end
    
    unless @meeting.accessible_for?(current_user)
      flash[:alert] = I18n.t("meeting.you_dont_have_access")
      redirect_to dashboard_meetings_path
      return
    end  
    
    @is_running = @meeting.running?
    @date = params[:date]
    @mode = params[:mode]
    render :join  
  end
  
  def update
    if @meeting.update_attributes(meeting_params)
      flash[:success] = I18n.t("meeting.update_meeting_success")
    else
      flash.now[:alert] = I18n.t("meeting.update_meeting_error")
    end
    respond_modal_with @meeting, location: dashboard_meetings_path
  end
  
  def details
    @date = params[:date]
    @recordings = @meeting.recordings
    respond_modal_with @meeting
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
    
    @date = params[:date]

    if @meeting.running? || (current_user && @meeting.owned_by?(current_user))
      # Determine if the user needs to join as a moderator.
      opts[:user_is_moderator] = @meeting.owned_by?(current_user)

      # Check if the user has specified which client to use
      settings = JSON.parse(@meeting[:settings])
      opts[:join_via_html5] = true
            
      @meeting.add_attendee(current_user) if current_user

      @meeting_join_url = @meeting.join_path(@join_name, opts, current_user&.uid)
      
      respond_to do |format|
        format.html { redirect_to @meeting_join_url }
        format.js
      end
    else
      # They need to wait until the meeting begins.
      render :wait
    end
  end
  
  def destroy
    @meeting.destroy if @meeting.can_managed_by?(current_user)
  rescue => exception
    flash[:alert] = I18n.t("meeting.destroy_meeting_error")
  ensure 
    redirect_to dashboard_meetings_path
  end

  def start
    # Join the user in and start the meeting.
    opts = default_meeting_options
    opts[:user_is_moderator] = true

    # Include the user's choices for the meeting settings
    settings = JSON.parse(@meeting[:settings])
    opts[:mute_on_start] = settings["muteOnStart"] if settings["muteOnStart"]
    
    @meeting.add_attendee(current_user)
    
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
    redirect_to meeting_logout_path(@meeting)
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
  
  def register
    unless current_user
      session[:registration_on_meeting_id] = @meeting.id
      flash[:notice] = I18n.t('meeting.registration.login_required_notification')
      redirect_to(dashboard_login_path) && return
    end
    
    if @meeting.register(candidate: current_user)
      flash[:success] = I18n.t('meeting.registration.success')
    else
      flash[:alert] = I18n.t('meeting.registration.error')
    end
    redirect_to dashboard_meeting_path(@meeting)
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
    
    def meeting_logout_path(meeting)
      return dashboard_meeting_path(meeting) unless current_user
      if current_user.school_tutor? &&
         meeting.owned_by?(current_user) &&
         !meeting.running? &&
         meeting.groups.any?
        #suggest to create homework link
        dashboard_meetings_path(hw_meeting_id: meeting.id)
      else
        dashboard_meetings_path
      end        
    end  

    def meeting_params
      params.require(:meeting).permit(:name, :description, :start_time, 
                                      :time_zone, :public, :recurring, :access_mode,
                                      :user_id, :creator_id, :send_email,
                                      participant_ids: [], group_ids: [])
    end
    
    def init_possible_participants
      @possible_participants = if company_admin_interface?
        current_user.company.contacts
      else 
        current_user.pupils.ordered
      end  
    end
    
    def init_company_employees
      @employees = if company_admin_interface?
        current_user.company.users.ordered
      else 
        User.none
      end    
    end
    
    def find_meetings
      return unless current_user
      meetings = current_user.accessible_meetings
      start = params.fetch(:start_date, Time.zone.now).to_date
      @events = meetings.flat_map{ |e| e.calendar_events(start.beginning_of_month, start.end_of_month) }
      @upcoming_events = if params[:search].present?
        meetings.with_name(params[:search]).flat_map{ |m| m.calendar_events(Time.zone.now, Time.zone.now + 3.months) }
      else  
        meetings.flat_map{ |m| m.calendar_events(Time.zone.now, Time.zone.now + 2.weeks) }
      end  
      @upcoming_events = @upcoming_events.select { |e| e.start_time && e.start_time >= Time.zone.now }
                                         .sort_by { |e| e.start_time }               
    end  

    def find_meeting
      @meeting = Meeting.find_by_uid params[:meeting_uid]
      unless @meeting
        flash[:alert] = I18n.t("meeting.unable_to_find_meeting")
        redirect_to(dashboard_meetings_path) && return 
      end  
    end
end
