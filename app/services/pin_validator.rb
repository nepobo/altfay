class PinValidator

  def initialize(code, user)
    @user = user
    @pin = @user.pins.find_by_code(code.strip)
  end

  def perform
    check_validity && check_date
  end

  def check_validity
    if @pin
      true
    else
      @message = I18n.t("verify.incorrect_pin_code") 
      false
    end
  end

  def check_date
    if Time.now > @pin.created_at + User::Pin::SMS_PIN_EXPIRATION_IN_MINUTES.minutes
      @message = I18n.t("verify.pin_is_expired")
      return false
    end
    true
  end

  def error_message
    @message
  end
end
