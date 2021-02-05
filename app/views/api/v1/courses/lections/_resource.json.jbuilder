json.extract! resource, :id

json.name resource.content&.name
json.url resource.content&.url