# frozen_string_literal: true

class Dashboard::AccountActivationsController < DashboardController
  include Verifier

  before_action :ensure_unauthenticated
  before_action :find_user
  skip_before_action :ensure_user_activated?

  def new
    if @user.allowed_to_send_new_pin?
      render :request_code
    else
      redirect_to dashboard_account_activation_submit_code_path(@user)
    end    
  end
  
  def request_code
    sms = SmsService.new({ user: @user,
                           phone: params[:phone] })

    if sms.perform
      redirect_to dashboard_account_activation_submit_code_path(@user)
    else
      flash[:alert] = sms.error_message
      redirect_to dashboard_account_activation_path(@user)
    end
  end
  
  def submit_code
    unless request.post? 
      @new_pin_time_left = calculate_time_left_to_new_pin 
      render(:submit_code) && return
    end
    
    v = ValidatePin.new(params[:code], @user)

    if v.perform
      @user.activate
      UserMailer.wellcome_email(@user).deliver_now
      flash[:success] = I18n.t("verify.activated")
      login(@user)
    else
      flash[:alert] = v.error_message
      redirect_to dashboard_account_activation_submit_code_path(@user)
    end
  end  

  private
  
  def ensure_unauthenticated
    redirect_to(dashboard_room_path(current_user.main_room)) && return if current_user && current_user.activated?
  end

  def find_user
    @user = User.find_by!(uid: params[:user_uid])
  end
  
  def calculate_time_left_to_new_pin
    last_pin = @user.pins.last
    (last_pin.created_at + User::SMS_DELIVERY_DELAY_IN_MINUTES.minutes - Time.now).round
  end  
end
