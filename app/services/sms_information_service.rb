class SmsInformationService  
  def initialize(params)
    @user = params[:user]
    @text = params[:text]
  end

  def perform
    send_sms
  end
  
  def send_sms 
    return true if Rails.env.development?
     
    url = URI.parse(URI.escape("http://sms.ru/sms/send?api_id=#{ENV['SMS_RU_API_KEY']}&to=#{@user.phone_e164.gsub(/[\D]/, '')}&msg=#{@text}"))

    req = Net::HTTP::Get.new(url.to_s)
    res = Net::HTTP.start(url.host, url.port) {|http|
      http.request(req)
    }

    return true if res.body =~ /^(100|101|102|103)/
    
    @message = I18n.t("verify.sms_delivery_error")
    @message = res.body
    false
  end

  def error_message
    @message
  end
end
