class Api::V1::MeetingsController < DashboardApiController
  respond_to :json
  skip_before_action :check_user_presence

  def index
    user = User.find_by_id(params[:user_id])

    if user
      meetings = user.meetings

      meetings_with_recordings = meetings.map do |meeting|
        return if meeting.recordings.empty?
        meeting_json = meeting.as_json
        meeting_json[:recordings] = meeting.recordings.available_for(user).as_json
        meeting_json
      end

      render json: meetings_with_recordings, status: :ok
    else
      render json: { error: "User not found" }, status: :not_found
    end
  end
end
