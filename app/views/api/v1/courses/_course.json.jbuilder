json.extract! course, :id, :title, :sub_title, :description, :status,
                      :slug, :expiry_period, :promo_video_id, :type

json.category do
  json.id course.category.id
  json.name course.category.name
end

json.image_url course.image_url

json.sections course.sections.includes(:lections).ordered do |section|
  json.partial! 'api/v1/courses/sections/section', section: section
end

json.lections course.lections.ordered do |lection|
  json.partial! 'api/v1/courses/lections/lection', lection: lection
end

json.author do
  json.name course.user.full_name
  json.image_url course.user&.page.user_avatar.thumb.url
  json.short_description course.user&.page.short_description
  json.description course.user&.page.description
end

json.promo_video do
  json.partial! 'api/v1/files/file', file: course.promo_video
end if course.promo_video.present?

json.price course.price
json.discount_price course.discount_price

json.show_preview_btn course.lections.any? && course.type == 'Course::GeneralCourse'
json.show_delete_btn course.licenses.blank?

json.ready_for_publication course.user&.profile&.bank_mid.present?

json.package course.type == 'Course::PackageCourse'