# frozen_string_literal: true

class NotificationsChannel < ApplicationCable::Channel
  attr_accessor :channel
  
  def subscribed
    reject if current_user.blank?
    @channel ||= "notifications_#{current_user.id}_channel"
    stream_from @channel
    #current_user.update_online_status(true)
  end

  def unsubscribed
  end
end
