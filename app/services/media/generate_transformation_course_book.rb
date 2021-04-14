class Media::GenerateTransformationCourseBook
  
  def initialize(book)
    @book = book
  end  
  
  def perform
    url = "#{app_config.media_server_url}/api/v1/transformation_course_books.json"
    data = { book_id: @book.id,
             name: @book.user_name,
             code1: 7,
             code2: 10,
             code3: 20
           }
    response = Media::Request.new(url, data).post
    return false unless response.present?
    result = JSON.parse(response.body)
    result["success"]
  rescue JSON::ParserError => e 
    false
  end
end
