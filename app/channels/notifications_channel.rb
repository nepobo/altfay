class NotificationsChannel < ApplicationCable::Channel
  attr_accessor :channel
  
  def subscribed
    reject if current_user.blank?
    @channel ||= "notifications_#{current_user.id}_channel"
    stream_from @channel
    current_user.set_online
  end

  def unsubscribed
    current_user.set_offline
  end
end
