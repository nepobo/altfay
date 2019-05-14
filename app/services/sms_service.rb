class SmsService
  def initialize(params)
    @user = params[:user]
    @phone = params[:phone]
  end

  def perform
    generate_pin && send_sms
  end

  def generate_pin
    @code = rand(100..99999).to_s.rjust(5, "0")
    Pin.create(code: @code,
               user_id: @user.id
              )
  end

  def send_sms    
    url = URI.parse("http://sms.ru/sms/send?api_id=#{ENV['SMS_RU_API_KEY']}&to=#{@phone.gsub(/[\D]/, '')}&text=#{@code}")

    req = Net::HTTP::Get.new(url.to_s)
    res = Net::HTTP.start(url.host, url.port) {|http|
      http.request(req)
    }

    if res.body =~ /^(202|207)/
      @message = I18n.t("verify.sms_delivery_error")
      return false
    end
    return true

  end

  def error_message
    @message
  end

end
