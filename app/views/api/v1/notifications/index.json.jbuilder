json.notifications @notifications do |notification|
  json.extract! notification, :id, :created_at, :is_read, :avatar_url, :message
end

json.unreadCount @unread_notifications_size
