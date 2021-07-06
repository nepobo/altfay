json.array! @courses do |course|
  json.partial! 'course_details', course: course
end