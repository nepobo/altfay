json.extract! lection, :id, :title, :description, :course_section_id,
                       :content_type, :content_id

json.content do 
  json.id lection.content&.id
  json.is_video lection.video?
  json.is_survey lection.survey?
  json.is_recording lection.recording?
  json.name lection.content&.name
  if lection.document_or_video?
    json.url lection.content&.url
    json.file_type lection.content&.file_type
  end  
  if lection.video?
    json.hls_url lection.content&.content.hls_manifest_url
    json.hls_sd_url lection.content&.content.hls_manifest_url('sd')
    json.hls_hd_url lection.content&.content.hls_manifest_url('hd')
    json.image_url lection.content.image_url
    json.duration distance_of_time_in_words(lection.content.duration || 0)
    json.multiformat lection.content.content.multiformat
    json.video_id  lection.content.content.id
  end
  if lection.recording?
    json.url recording_bbb_url(lection.content.url)
  end  
end

json.editable lection.editable?

json.resources lection.resources do |resource| 
  json.partial! 'api/v1/courses/lections/resource', resource: resource
end 

json.links lection.links do |link| 
  json.partial! 'api/v1/courses/lections/link', link: link
end 

