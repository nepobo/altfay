class NotificationChannel < ApplicationCable::Channel
  def subscribed
    stream_from "#{current_user&.id}_notification_channel"
  end
end
