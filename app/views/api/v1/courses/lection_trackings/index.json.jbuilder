json.array! @trackings do |tracking| 
  json.partial! 'tracking', tracking: tracking
end 