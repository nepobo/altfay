module MediaManager
  class CourseImageCreator

    def initialize(course, image_data)
      @course = course
      @image_data = image_data
    end

    def perform
      server_url = Rails.env.staging? ?
                 'https://storagebeta.tutorstudio.ru/' :
                  app_config.media_server_url
      url = "#{server_url}/api/v1/course_images.json"
      data = {user_id: @course.user_id,
              course_id: @course.id,
              image: @image_data}
      response = MediaManager::Request.new(url, data).post
      return false unless response.present?
      result = JSON.parse(response.body)
      result["success"]
    rescue JSON::ParserError => e
      false
    end
  end
end
