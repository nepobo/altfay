class Api::V1::NotificationsController < DashboardApiController
  respond_to :json
  
  def index
    notifications = Notification.for_user(current_user).take(10)
    render json: notifications, each_serializer: NotificationSerializer
  end
end
