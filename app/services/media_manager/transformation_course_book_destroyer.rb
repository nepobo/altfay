module MediaManager
  class TransformationCourseBookDestroyer
    def initialize(book)
      @book = book
    end

    def perform
      url = "#{app_config.media_server_url}/api/v1/transformation_course_books/#{@book.id}.json"
      response = MediaManager::Request.new(url).delete
      return false unless response.present?
      result = JSON.parse(response.body)
      result["success"]
    rescue JSON::ParserError => e
      false
    end
  end
end
