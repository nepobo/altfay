module MediaManager
  class DocumentCreator
    def initialize(document)
      @document = document
    end

    def perform
      url = "#{app_config.media_server_url}/api/v1/documents.json"
      data = {file_uid: @document.file_uid,
              user_id: @document.user_id,
              file_type: @document.file_type}
      response = MediaManager::Request.new(url, data).post
      return false unless response.present?
      result = JSON.parse(response.body)
      result["success"]
    rescue JSON::ParserError => e
      false
    end
  end
end
