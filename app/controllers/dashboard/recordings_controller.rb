# frozen_string_literal: true

class Dashboard::RecordingsController < DashboardController
  before_action :find_meeting, only: [:update_recording, :delete_recording]
  before_action :verify_meeting_ownership, only: [:update_recording, :delete_recording]

  META_LISTED = "gl-listed"
  
  layout "dashboard/files"
  
  respond_to :html, :json
  
  def index 
    @recordings = current_user.all_recordings
  end
    
  # POST /:meetingID/:record_id
  def update_recording  
    meta = {
      "meta_#{META_LISTED}" => (params[:state] == "public"),
      "meta_name" => params[:name]
    }

    res = @meeting.update_recording(params[:record_id], meta)

    if res[:updated] 
      flash[:success] = I18n.t("recording.successfully_updated")
    else 
      flash[:alert] = I18n.t("recording.unable_to_update")
    end         
      
    redirect_to dashboard_recordings_path
  end

  # DELETE /:meetingID/:record_id
  def delete_recording
    @meeting.delete_recording(params[:record_id])
    redirect_to dashboard_recordings_path
  end

  private

  def find_meeting
    @meeting = Meeting.find_by!(bbb_id: params[:meetingID])
  end

  # Ensure the user is logged into the room they are accessing.
  def verify_meeting_ownership
    redirect_to dashboard_root_path unless ( @meeting.owned_by?(current_user) ||
                                             current_user.admin? )
  end
end
