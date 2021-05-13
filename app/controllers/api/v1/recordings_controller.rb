class Api::V1::RecordingsController < DashboardApiController
  respond_to :json
  
  def index
    @recordings = current_user.recordings.ordered
  end  

end  