class Api::V1::NotificationsController < Api::V1::ApiBaseController
  skip_before_action :authorize
  
  respond_to :json
  
  def index
    notifications = current_user.notifications.take(10)
    render json: notifications, each_serializer: NotificationSerializer
  end  

end
