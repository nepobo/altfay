class NotificationsController < ApplicationController
  before_action :find_notification, only: :show

  respond_to :html, :json

  def index
    @notifications = current_user.notifications
                                 .ordered
                                 .page(params[:page] || 1)
                                 .per(8)
  end

  def show
    @notification.read
    NotificationsChannelBroadcast.new(user: current_user)
                                 .send_new_unread_notifications_size
    respond_modal_with @notification
  end

  private

  def find_notification
    @notification = current_user.notifications.find params[:id]
  end
end
