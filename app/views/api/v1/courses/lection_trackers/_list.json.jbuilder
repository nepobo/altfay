json.array! trackers do |tracker| 
  json.partial! 'api/v1/courses/lection_trackers/tracker', tracker: tracker
end 