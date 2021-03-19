json.array! @licenses do |license| 
  json.partial! 'license', license: license
end  