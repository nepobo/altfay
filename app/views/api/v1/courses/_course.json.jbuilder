#json.key_format! camelize: :lower

json.extract! course, :id, :title, :sub_title, :description

json.category do
  json.id course.category.id
  json.name course.category.name
end   
