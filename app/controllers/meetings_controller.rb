class MeetingsController < ApplicationController
  include RecordingsHelper
  include ApplicationHelper
  
  respond_to :html, :json, :xlsx
  
  skip_before_action :ensure_user_logged_in, only: [:show,
                                                    :details,
                                                    :join,
                                                    :logout,
                                                    :register]
  before_action :find_meetings, only: :index
  before_action :find_meeting, except: [:index, :create, :new, :search]
  before_action :init_possible_participants, only: [:new, 
                                                    :edit, 
                                                    :create, 
                                                    :update]
  before_action :init_meeting_date, only: [:show, :join]                                                  
  
  def index
  end
  
  def search
    base_scope = current_user.accessible_meetings
    @search = params[:search]
    @events = base_scope
              .with_name(@search)
              .flat_map{ |m| m.calendar_events(Time.zone.now - 6.months, 
                                               Time.zone.now + 3.months) }
    respond_to do |format|
      format.js
      format.html { redirect_to(meetings_path) }
    end                                             
  end  
  
  def new
    access_mode = current_user.school_tutor? ? 'for_groups' : 'public'
    @meeting = Meeting.new(access_mode: access_mode, send_email: true)
    authorize @meeting, :new?
    @meeting.time_zone = current_user.time_zone
    respond_modal_with @meeting
  end  
  
  def create
    @meeting = Meeting.new(meeting_params)
    authorize @meeting, :create?

    if @meeting.save
      flash[:success] = t('meeting.create_meeting_success')
    else
      flash[:alert] = t('meeting.create_meeting_error')
    end
    respond_modal_with @meeting, location: meetings_path
  end
  
  def edit
    respond_modal_with @meeting
  end 

  def show
    @is_running = @meeting.running?
    @mode = params[:mode]
        
    if current_user.blank?
      if @meeting.access_public?
        render :join_public
        return
      elsif @meeting.access_registration?
        render :meeting_registration_form_public
        return  
      else 
        redirect_to(login_path) && return
      end    
    end
    
    if @meeting.access_registration? &&
      !@meeting.participants.exists?(id: current_user.id)
        render :meeting_registration_form
        return 
    end
    
    unless @meeting.accessible_for?(current_user)
      flash[:alert] = t('meeting.you_dont_have_access')
      redirect_to meetings_path
      return
    end  
    
    render :join
  end
  
  def update
    if @meeting.update_attributes(meeting_params)
      flash[:success] = t('meeting.update_meeting_success')
    else
      flash.now[:alert] = t('meeting.update_meeting_error')
    end
    respond_modal_with @meeting, location: meetings_path
  end
  
  def details
    @date = if params[:date].present?
      begin
        Date.parse(params[:date])
      rescue => e
        flash[:alert] = t('.invalid_link')
        redirect_to(meetings_path) && return
      end
    else
      @meeting.start_time.to_date
    end
    @recordings = @meeting.recordings.available_for(current_user)
    respond_modal_with @meeting
  end  
  
  def join
    if current_user.blank? && !@meeting.access_public?
      redirect_to login_path && return 
    end 
        
    opts = default_meeting_options
    
    @join_name = if current_user
      current_user.full_name
    else 
      params[:meeting] ? params[:meeting][:join_name] : nil 
    end
    
    unless @join_name
      redirect_to meeting_path(@meeting, date: @meeting_date) 
      return
    end  
    
    if current_user && !@meeting.owned_by?(current_user)
      @meeting.owner.add_subscriber(current_user)
    end
    
    session = @meeting.sessions.ordered.last
    
    if @meeting.running? || (current_user && @meeting.owned_by?(current_user))
      # Determine if the user needs to join as a moderator.
      opts[:user_is_moderator] = @meeting.owned_by?(current_user)

      # Check if the user has specified which client to use
      settings = JSON.parse(@meeting[:settings])
      opts[:join_via_html5] = true
            
      @meeting_join_url = @meeting.join_path(@join_name, opts, current_user)
      
      respond_to do |format|
        format.html { redirect_to @meeting_join_url }
        format.js
      end
    else
      # They need to wait until the meeting begins.
      render :wait
    end
  end
  
  def delete_modal
    respond_modal_with @meeting
  end  
  
  def destroy
    redirect_to meetings_path unless @meeting.can_managed_by?(current_user)
    
    if params[:with_recordings]
      @meeting.recordings.destroy_all
      @meeting.destroy
    else
      @meeting.destroy
    end
  rescue => exception
    flash[:alert] = t('meeting.destroy_meeting_error')
  ensure 
    redirect_to meetings_path
  end

  def start
    # Join the user in and start the meeting.
    opts = default_meeting_options
    opts[:user_is_moderator] = true

    # Include the user's choices for the meeting settings
    settings = JSON.parse(@meeting[:settings])
    opts[:mute_on_start] = settings['muteOnStart'] if settings['muteOnStart']
        
    begin
      redirect_to @meeting.join_path(current_user.full_name, opts, current_user)
    rescue BigBlueButton::BigBlueButtonException => exc
      error = I18n.t(exc.key.to_s.underscore, default: I18n.t('bigbluebutton_exception'))
      redirect_to meeting_path(@meeting), alert: error
    end

    # Notify users that the room has started.
    # Delay 5 seconds to allow for server start, although the request will retry until it succeeds.
    NotifyUserWaitingJob.set(wait: 5.seconds).perform_later(@meeting)
  end

  def logout
    redirect_to meeting_logout_path(@meeting)
  end
  
  def notify
    flash[:success] = t('meeting.notifications_were_successfully_sent')
    @meeting.send_new_meeting_notifications
    redirect_back(fallback_location: root_path)
  end
  
  def export_attendees
    @attendees = @meeting.grouped_attendees
    respond_to do |format|
      format.xlsx {
        response.headers[
          'Content-Disposition'
        ] = "attachment; filename=#{t('meeting.attendees')}.xlsx"
      }
      format.html { redirect_to meeting_path(@meeting) }
    end
  end
  
  def register
    unless current_user
      session[:registration_on_meeting_id] = @meeting.id
      flash[:notice] = t('meeting.registration.login_required_notification')
      redirect_to(login_path) && return
    end
    
    if @meeting.register(candidate: current_user)
      flash[:success] = t('meeting.registration.success')
    else
      flash[:alert] = t('meeting.registration.error')
    end
    redirect_to meeting_path(@meeting)
  end

  private
    
    def meeting_params
      params.require(:meeting).permit(:name, :description, :start_time, :end_date,
                                      :time_zone, :public, :recurring, :access_mode,
                                      :user_id, :creator_id, :send_email,
                                      participant_ids: [], group_ids: [])
    end
    
    def meeting_logout_path(meeting)
      return meeting_path(meeting) unless current_user
      if current_user.school_tutor? &&
         meeting.owned_by?(current_user) &&
         !meeting.running? &&
         meeting.groups.any?
        #suggest to create homework link
        meetings_path(hw_meeting_id: meeting.id)
      else
        meetings_path
      end        
    end
    
    def init_possible_participants
      @possible_participants = current_user.contacts.ordered  
    end
            
    def find_meetings
      return unless current_user
      meetings = current_user.accessible_meetings
      start = params.fetch(:start_date, Time.zone.now).to_date
      @events = []
      meetings.each do |meeting|
        meeting_groups = MeetingGroup.where(meeting_id: meeting.id)
        k = 0
        meeting_groups.each do |meeting_group|
          k+=1 if Group.find_by(id: meeting_group.user_group_id).undiscarded?
        end
        @events += meeting.calendar_events(start.beginning_of_month - 6, start.end_of_month+6) if k != 0
      end
      # @events = meetings.flat_map{ |e| e.calendar_events(start.beginning_of_month - 6, start.end_of_month+6) }
    end

    def find_meeting
      @meeting = Meeting.find_by_uid params[:meeting_uid]
      unless @meeting
        flash[:alert] = I18n.t("meeting.unable_to_find_meeting")
        redirect_to(root_path) && return 
      end  
    end
    
    def init_meeting_date
      @meeting_date = if params[:date].present? 
        begin
          Date.parse(params[:date])
        rescue => e
          flash[:alert] = t('.invalid_link')
          redirect_to(meetings_path) && return
        end  
      else
        @meeting.start_time.to_date
      end
    end  
end
