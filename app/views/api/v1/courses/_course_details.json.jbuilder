json.extract! course, :id, :title, :sub_title, :status,
                      :slug, :expiry_period, :promo_video_id, :type

json.package course.type == 'Course::PackageCourse'

json.category do
  json.id course.category.id
  json.name course.category.name
end

json.image_url course.image_url                    