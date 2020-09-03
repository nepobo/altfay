require "notifications_channel_broadcast"

class Dashboard::Users::NotificationsController < DashboardController
  before_action :find_notification, only: :show
  
  respond_to :html, :json

  def show
    @notification.read
    NotificationsChannelBroadcast.new(user: current_user).send_new_unread_notifications_size
    respond_modal_with @notification
  end
  
  private 
  
  def find_notification
    @notification = current_user.notifications.find params[:id]
  end    
end  
