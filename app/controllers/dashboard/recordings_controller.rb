# frozen_string_literal: true

class Dashboard::RecordingsController < DashboardController
  before_action :find_meeting
  before_action :verify_meeting_ownership

  META_LISTED = "gl-listed"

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
