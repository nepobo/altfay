# frozen_string_literal: true

class Dashboard::RecordingsController < DashboardController
  before_action :find_meeting, only: [:update_recording, :delete_recording]
  before_action :verify_meeting_ownership, only: [:update_recording, :delete_recording]

  META_LISTED = "gl-listed"
  
  def index 
    render template: "dashboard/shared/error_notification"
    return 
    #@recordings = current_user.all_recordings
  end 

  # POST /:meetingID/:record_id
  def update_recording
    meta = {
      "meta_#{META_LISTED}" => (params[:state] == "public"),
    }

    res = @meeting.update_recording(params[:record_id], meta)

    # Redirects to the page that made the initial request
    redirect_to request.referrer if res[:updated]
  end

  # DELETE /:meetingID/:record_id
  def delete_recording
    @meeting.delete_recording(params[:record_id])

    # Redirects to the page that made the initial request
    redirect_to request.referrer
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
