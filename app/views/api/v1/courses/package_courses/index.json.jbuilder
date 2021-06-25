json.array! @courses do |course|
  json.partial! 'api/v1/courses/course_details', course: course
end