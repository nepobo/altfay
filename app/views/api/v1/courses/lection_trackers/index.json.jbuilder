json.array! @trackers do |tracker| 
  json.partial! 'tracker', tracker: tracker
end 