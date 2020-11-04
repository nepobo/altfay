json.extract! attachment, :id, :attachment_type, :attachment_id

json.url attachment.attachment.url

json.name attachment.attachment.name

json.image_url attachment.attachment.image_url

json.is_video attachment.attachment.video?