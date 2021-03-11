json.array! trackings do |tracking| 
  json.partial! 'api/v1/courses/lection_trackings/tracking', tracking: tracking
end 