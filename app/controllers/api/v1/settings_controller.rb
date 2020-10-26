class Api::V1::SettingsController < Api::V1::ApiBaseController
  skip_before_action :authorize
  
  respond_to :json
  
  def get_storage_limit
    render json: { limit: current_user.file_storage_limit_in_bytes, 
                   used_space: current_user.used_storage_space }
  end  

end
