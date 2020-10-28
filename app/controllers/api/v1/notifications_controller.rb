module Api
  module V1
    class NotificationsController < ApiBaseController
      skip_before_action :authorize
      
      respond_to :json
      
      def index
        notifications = Notification.for_user(current_user).take(10)
        render json: notifications, each_serializer: NotificationSerializer
      end  

    end
  end
end
