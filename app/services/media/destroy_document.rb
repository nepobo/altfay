class Media::DestroyDocument
  
  def initialize(document)
    @document = document
  end  
  
  def perform
    url = "#{app_config.media_server_url}/api/v1/documents/#{@document.file_uid}.json"
    response = Media::Request.new(url).delete
    return false unless response.present?
    result = JSON.parse(response.body)
    result["success"]
  rescue JSON::ParserError => e 
    false  
  end
end
