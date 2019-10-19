class Media::DestroyVideo
  
  def initialize(video)
    @video = video
  end  
  
  def perform
    url = "#{app_config.media_server_url}/api/v1/videos/#{@video.file_uid}.json"
    response = Media::Request.new(url).delete
    result = JSON.parse(response.body)
    result["success"]
  rescue Exception => e
    false
  end
end
