class Api::V1::MeetingsController < DashboardApiController
  respond_to :json
  skip_before_action :check_user_presence

  def index
    company = Company.find_by_id(params[:company_id] || 1)

    if company
      tutors = company.tutors
      all_meetings_with_recordings = []

      tutors.each do |user|
        user_meetings = user.meetings

        user_meetings_with_recordings = user_meetings.map do |meeting|
          next if meeting.recordings.empty?
          meeting_json = meeting.as_json
          meeting_json[:recordings] = meeting.recordings.available_for(user).as_json
          meeting_json[:tutor_name] = user.full_name
          meeting_json
        end.compact

        all_meetings_with_recordings.concat(user_meetings_with_recordings) if user_meetings_with_recordings.any?
      end

      render json: all_meetings_with_recordings, status: :ok
    else
      render json: { error: "Company not found" }, status: :not_found
    end
  end
end
