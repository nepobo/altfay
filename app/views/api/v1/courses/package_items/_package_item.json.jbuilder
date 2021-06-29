json.extract! package_item, :id, :position

json.course do
  json.partial! 'api/v1/courses/course_details', course: package_item.course
end