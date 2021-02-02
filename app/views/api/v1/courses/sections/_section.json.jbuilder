json.extract! section, :id, :title, :description

json.lections section.lections do |lection|
  json.partial! 'api/v1/courses/lections/lection', lection: lection
end 

