module MediaManager
  class Request
    attr_reader :data, :uri

    def initialize(url, data = {})
      @data = data
      @uri = URI.parse url
    end

    def post
      http = build_http_agent
      response = http.request_post(uri.path, request_data, headers)
      response
    rescue Exception => e
      Rails.logger.error 'Exception when submit request to Media server'
      Rails.logger.error e
      false
    end

    def delete
      http = build_http_agent
      response = http.delete(uri.path, headers)
      response
    rescue Exception => e
      Rails.logger.error 'Exception when submit request to Media server'
      Rails.logger.error e
      false
    end

    private

    def build_http_agent
      http = Net::HTTP.new(uri.host, uri.port)
      http.use_ssl = (uri.scheme == 'https')
      http
    end

    def request_data
      if data.any?
        data.each.collect{|a,b| "#{a}=#{b}"}.join("&")
      else
        ""
      end
    end

    def headers
      headers = {'Authorization' => ENV["MEDIA_SERVER_API_KEY"],
                 'contentType' => 'application/json'}
    end
  end
end
