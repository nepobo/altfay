class SmsService  
  def initialize(params)
    @user = params[:user]
    @phone = @user.try(:phone)
    @action_type = params[:action_type]
  end

  def perform
    validate_phone && generate_pin && send_phone_call
  end
  
  def generate_pin
    @code = rand(100..99999).to_s.rjust(5, "0")
    @pin = User::Pin.new(code: @code, user_id: @user.id)
        
    last_pin = @user.pins.last

    if last_pin && 
       last_pin.action_type == @action_type &&
       last_pin.created_at > Time.now - User::Pin::SMS_DELIVERY_DELAY_IN_MINUTES.minutes
      @message = I18n.t('verify.sms_time_delivery_error', 
                         delay_time: User::Pin::SMS_DELIVERY_DELAY_IN_MINUTES)
      return false
    end
    
    @pin.save && @pin.set_action_type(@action_type)
  end

  def send_sms 
    return true if Rails.env.development?
     
    url = URI.parse("http://sms.ru/sms/send?api_id=#{ENV['SMS_RU_API_KEY']}&to=#{@phone_e164.gsub(/[\D]/, '')}&text=#{@code}")

    req = Net::HTTP::Get.new(url.to_s)
    res = Net::HTTP.start(url.host, url.port) {|http|
      http.request(req)
    }

    return true if res.body =~ /^(100|101|102|103)/
    
    @pin.update_attributes(error_message: res.body)
    @message = I18n.t("verify.sms_delivery_error")
    false
  end

  def send_phone_call
    return true if Rails.env.development?
    url = URI.parse("http://sms.ru/code/call?phone=#{@phone_e164.gsub(/[\D]/, '')}=&api_id=#{ENV['SMS_RU_API_KEY']}")

    req = Net::HTTP::Get.new(url.to_s)
    res = Net::HTTP.start(url.host, url.port) {|http|
      http.request(req)
    }

    body = JSON.parse(res.body)

    if body["status"] == "OK"
      @pin.code = body["code"]
      @pin.save
      return true 
    end  

    @pin.update_attributes(error_message: res.body)
    @message = I18n.t("verify.phone_call_error")
    false

  end


  def error_message
    @message
  end
  
  def validate_phone
    phone = Phonelib.parse(@phone)
    unless phone.valid? 
      @message = I18n.t("verify.incorrect_phone_number")
      return false
    end
    @phone_e164 = phone.e164
  end
end
