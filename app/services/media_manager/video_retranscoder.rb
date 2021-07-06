module MediaManager
  class VideoRetranscoder
    def initialize(video)
      @video = video
    end

    def perform
      url = "#{app_config.media_server_url}/api/v1/videos/#{@video.file_uid}/retranscode.json"
      response = MediaManager::Request.new(url).post
      return false unless response.present?
      result = JSON.parse(response.body)
      result["success"]
    rescue JSON::ParserError => e
      false
    end
  end
end
