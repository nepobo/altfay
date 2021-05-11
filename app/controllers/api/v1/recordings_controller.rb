class Api::V1::RecordingsController < DashboardApiController
  respond_to :json
  
  def index
    @recordings = Meeting::Recording.available_for(current_user)
  end  

end  