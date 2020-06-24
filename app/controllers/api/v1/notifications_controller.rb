class Api::V1::NotificationsController < Api::V1::ApiBaseController
  skip_before_action :authorize
  
  respond_to :json
  
  def index
    @notifications = current_user.notifications.take(4)
    @unread_notifications_size = current_user.notifications.unread.size
  end  

end
