json.extract! section, :id, :title, :description

lections = section.lections
Course::LectionPreloader.preload(lections)
json.lections lections do |lection|
  json.partial! 'api/v1/courses/lections/lection', lection: lection
end 

