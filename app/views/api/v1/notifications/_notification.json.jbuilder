json.extract! notification, :id, :created_at, :is_read

json.avatar_url notification.avatar_url

json.message notification.message

json.date notification.created_at.strftime('%d.%m.%Y %H:%M')