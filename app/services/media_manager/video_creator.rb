module MediaManager
  class VideoCreator
    def initialize(video)
      @video = video
    end

    def perform
      url = "#{app_config.media_server_url}/api/v1/videos.json"
      data = {file_uid: @video.file_uid,
              user_id: @video.user_id}
      response = MediaManager::Request.new(url, data).post
      return false unless response.present?
      result = JSON.parse(response.body)
      result["success"]
    rescue JSON::ParserError => e
      false
    end
  end
end
