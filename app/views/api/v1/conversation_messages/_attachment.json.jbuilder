json.extract! attachment, :id, :attachment_type, :attachment_id

json.url attachment.attachment.url

json.name attachment.attachment.title_with_extension

json.image_url attachment.attachment.image_url

json.is_video attachment.attachment_type == "User::Video"