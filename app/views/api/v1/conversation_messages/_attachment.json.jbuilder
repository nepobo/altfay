json.extract! attachment, :id, :attachment_type, :attachment_id

json.url user.attachment.url

json.name user.attachment.title

json.image_url user.attachment.image_url

json.is_video user.attachment_type == "User::Video"