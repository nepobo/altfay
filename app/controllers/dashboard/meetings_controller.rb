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
    @meeting = current_user.meetings.new
    @meeting.time_zone = current_user.time_zone
    @room = @meeting.build_room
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
      recs = @meeting.room.recordings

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

  # POST /:room_uid/join
  def join
    opts = default_meeting_options
    unless @room.owned_by?(current_user)
      # Assign join name if passed.
      if params[@room.invite_path]
        @join_name = params[@room.invite_path][:join_name]
      elsif !params[:join_name]
        # Join name not passed.
        return
      end
      @room.owner.add_workspace_user(current_user)
    end

    # create or update cookie with join name
    cookies.encrypted[:greenlight_name] = @join_name unless cookies.encrypted[:greenlight_name] == @join_name

    if @room.running? || @room.owned_by?(current_user)
      # Determine if the user needs to join as a moderator.
      opts[:user_is_moderator] = @room.owned_by?(current_user)

      # Check if the user has specified which client to use
      room_settings = JSON.parse(@room[:room_settings])
      opts[:join_via_html5] = true
      
      send_by_email_browser_information

      if current_user
        redirect_to @room.join_path(current_user.name, opts, current_user.uid)
      else
        join_name = params[:join_name] || params[@room.invite_path][:join_name]
        redirect_to @room.join_path(join_name, opts)
      end
    else
      # They need to wait until the meeting begins.
      render :wait
    end
  end

  # DELETE /:room_uid
  def destroy
    # Don't delete the users home room.
    @room.destroy if @room.owned_by?(current_user) && @room != current_user.main_room

    redirect_to dashboard_room_path(current_user.main_room)
  end

  # POST /:room_uid/start
  def start
    # Join the user in and start the meeting.
    opts = default_meeting_options
    opts[:user_is_moderator] = true

    # Include the user's choices for the room settings
    room_settings = JSON.parse(@room[:room_settings])
    opts[:mute_on_start] = room_settings["muteOnStart"] if room_settings["muteOnStart"]
    opts[:join_via_html5] = true

    begin
      redirect_to @room.join_path(current_user.name, opts, current_user.uid)
    rescue BigBlueButton::BigBlueButtonException => exc
      redirect_to dashboard_room_path(@room), alert: I18n.t(exc.key.to_s.underscore, default: I18n.t("bigbluebutton_exception"))
    end

    # Notify users that the room has started.
    # Delay 5 seconds to allow for server start, although the request will retry until it succeeds.
    NotifyUserWaitingJob.set(wait: 5.seconds).perform_later(@room)
  end

  # POST /:room_uid/update_settings
  def update_settings
    begin
      raise "Room name can't be blank" if room_params[:name].empty?

      @room = Room.find_by!(uid: params[:room_uid])
      # Update the rooms settings
      update_room_attributes("settings")
      # Update the rooms name if it has been changed
      update_room_attributes("name") if @room.name != room_params[:name]
    rescue StandardError
      flash[:alert] = I18n.t("room.update_settings_error")
    else
      flash[:success] = I18n.t("room.update_settings_success")
    end
    redirect_to dashboard_room_path(@room)
  end

  def logout
    # Redirect the correct page.
    redirect_to dashboard_meeting_path(@meeting)
  end

  private
  
  def send_by_email_browser_information
    browser_name = [browser.name, browser.full_version].join('. ')
    flatform = [browser.platform.name, browser.platform.version].join('. ')
    BrowserDetectMailer.join_meeting_email(current_user, @room.owner, browser_name, flatform).deliver_now
  rescue => e
    logger.error e
  end  

  def update_room_attributes(update_type)
    if @room.owned_by?(current_user) && @room != current_user.main_room
      if update_type.eql? "name"
        @room.update_attributes(name: params[:room_name] || room_params[:name])
      elsif update_type.eql? "settings"
        room_settings_string = create_room_settings_string(room_params[:mute_on_join])
        @room.update_attributes(room_settings: room_settings_string)
      end
    end
  end

  def create_room_settings_string(mute_res)
    room_settings = {}
    room_settings["muteOnStart"] = mute_res == "1" ? true : false
    room_settings["joinViaHtml5"] = true
    room_settings.to_json
  end

  def meeting_params
    params.require(:meeting).permit! #(:name, room: {:auto_join, :mute_on_join})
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
