class Push::ApiSender
  def initialize(registration_ids, title, message, link, tag)
    @registration_ids = registration_ids
    @message = message
    @title = title
    @link = link
    @tag = tag
    @app_name = "altfay"
  end

  def perform
    fcn_push_proxy_post
  end

  def fcn_push_proxy_post
    url = URI.parse(Rails.application.credentials.rpush[:api_gate])
    http = Net::HTTP.new(url.host, url.port)
    http.use_ssl = true if url.scheme == "https"
    request = Net::HTTP::Post.new(url.path)
    request.content_type = "application/json"
    request.body = { registration_ids: @registration_ids,
                     app_name: @app_name,
                     message: @message,
                     title: @title,
                     link: @link,
                     tag: @tag }.to_json
    response = http.request(request)
    response.body
    Rails.logger.info response.body
  rescue => e
    Rails.logger.info e.message
    return false
  end
end
