json.extract! license, :id

json.user_name license.user.full_name
json.order_date license.order&.completed_at&.strftime("%d.%m.%Y") || '-'
json.group_name license.group&.name
json.expire_date license.expires_at&.strftime("%d.%m.%Y") || '-'
json.start_date license.start_date&.strftime("%d.%m.%Y") || '-'
json.progress [license.progress, '%'].join

