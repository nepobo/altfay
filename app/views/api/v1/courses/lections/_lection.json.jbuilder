json.extract! lection, :id, :title, :description

json.content do 
  json.id lection.content&.id
  json.name lection.content&.name
  json.url lection.content&.url
  json.image_url lection.content&.image_url
end  

