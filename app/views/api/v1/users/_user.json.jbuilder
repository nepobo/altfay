json.extract! user, :id, :uid, :first_name, :last_name, :avatar_url

json.avatar_url user.avatar&.url

json.avatar_present user.avatar.present?

json.full_name user.full_name