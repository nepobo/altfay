# frozen_string_literal: true

class Dashboard::MeetingsController < DashboardController
  include RecordingsHelper

  before_action :find_meeting, except: [:index, :create, :new]
  #before_action :verify_meting_ownership, except: [:create, :show, :join, :logout]
  
  def index
    @meetings = if params[:type] == 'previous' 
      current_user.meetings.previous
    else 
      current_user.meetings.upcoming
    end    
  end
  
  def new
    @meeting = current_user.meetings.new(public: true)
    @meeting.time_zone = current_user.time_zone
  end  
  
  def create
    @meeting = current_user.meetings.new(meeting_params)
    #@meeting.room_settings = create_room_settings_string(room_params[:mute_on_join])

    if @meeting.save
      #if room_params[:auto_join] == "1"
      #  start
      #else
        flash[:success] = I18n.t("meeting.create_meeting_success")
        redirect_to dashboard_meeting_path(@meeting)
      #end
    else
      flash[:alert] = I18n.t("meeting.create_meeting_error")
      render :new
    end
  end
  
  def edit
  end 

  def show
    if current_user && @meeting.owned_by?(current_user)
      recs = @meeting.recordings

      @recordings = recs
      @is_running = @meeting.running?
    else
      @name = if current_user
        current_user.full_name
      else
        ""
      end

      render :join
    end
  end

  def update
    if @meeting.update_attributes(meeting_params)
      flash[:success] = I18n.t("meeting.update_meeting_success")
      redirect_to dashboard_meeting_path(@meeting)
    else
      flash.now[:error] = I18n.t("meeting.update_meeting_error")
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
    opts = default_meeting_options
    unless @meeting.owned_by?(current_user)
      # Assign join name if passed.
      #if params[@meeting.invite_path]
      #  @join_name = params[@meeting.invite_path][:join_name]
      #elsif !params[:join_name]
        # Join name not passed.
      #  return
      #end
      @join_name = current_user.full_name
      @meeting.owner.add_subscriber(current_user)
    end

    if @room.running? || @room.owned_by?(current_user)
      # Determine if the user needs to join as a moderator.
      opts[:user_is_moderator] = @room.owned_by?(current_user)

      # Check if the user has specified which client to use
      settings = JSON.parse(@meeting[:settings])
      opts[:join_via_html5] = true
      
      send_by_email_browser_information

      #if current_user
      redirect_to @meeting.join_path(current_user.full_name, opts, current_user.uid)
      #else
      #  join_name = params[:join_name] || params[@room.invite_path][:join_name]
      #  redirect_to @room.join_path(join_name, opts)
      #end
    else
      # They need to wait until the meeting begins.
      render :wait
    end
  end

  def destroy
    @meeting.destroy if @meeting.owned_by?(current_user)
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

  def meeting_params
    params.require(:meeting).permit(:name, :description, :start_time, 
                                    :time_zone, :public, meeting_participants: [])
  end

  def find_meeting
    @meeting = Meeting.find_by!(uid: params[:meeting_uid])
  end

  #def verify_meeting_ownership
  #  bring_to_room unless @meeting.owned_by?(current_user)
  #end

  #def bring_to_room
  #  if current_user
  #    # Redirect authenticated users to their room.
  #    redirect_to dashboard_room_path(current_user.main_room)
  #  else
  #    # Redirect unauthenticated users to root.
  #    redirect_to dashboard_root_path
  #  end
  #end
end
