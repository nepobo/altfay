json.extract! course, :id, :title, :sub_title, :description

json.category do
  json.id course.category.id
  json.name course.category.name
end

json.image_url course.image_url

json.sections course.sections do |section|
  json.partial! 'api/v1/courses/sections/section', section: section
end 

json.price do
  json.id course.price.id
  json.price course.price.price
  json.discount_price course.price.discount_price
end