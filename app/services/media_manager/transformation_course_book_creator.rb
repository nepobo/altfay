module MediaManager
  class TransformationCourseBookCreator
    def initialize(book)
      @book = book
    end

    def perform
      url = "#{app_config.media_server_url}/api/v1/transformation_course_books.json"
      data = { book_id: @book.id,
               name: @book.user_name,
               code1: @book.code_day,
               code2: @book.code_month,
               code3: @book.code_year
             }
      response = MediaManager::Request.new(url, data).post
      return false unless response.present?
      result = JSON.parse(response.body)
      result["success"]
    rescue JSON::ParserError => e
      false
    end
  end
end
