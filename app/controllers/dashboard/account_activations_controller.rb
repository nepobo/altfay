# frozen_string_literal: true

class Dashboard::AccountActivationsController < DashboardController
  include Verifier

  before_action :ensure_unauthenticated
  skip_before_action :ensure_user_activated?
  
  layout "dashboard/application_nosidebar"

  def new
    unless current_user.allowed_to_send_new_pin_for_action?("activate_account")
      render :verify_code
      return
    end  
  end
  
  def request_code
    sms = SmsService.new({ user: current_user,
                           action_type: "activate_account" })

    if sms.perform
      render :verify_code
    else
      flash[:alert] = sms.error_message
      redirect_to dashboard_account_activation_path(current_user)
    end
  end
  
  def submit_code
    unless request.post? 
      render(:verify_code) && return
    end
    
    v = ValidatePin.new(params[:code], current_user)

    if v.perform
      current_user.activate
      flash[:success] = I18n.t("verify.activated")
      approve_invitation if session[:invitation_key].present?
      register_on_meeting if session[:registration_on_meeting_id].present?
      redirect_to return_to_url(current_user)
    else
      flash[:alert] = v.error_message
      render :verify_code
    end
  end  

  private
  
  def ensure_unauthenticated
    redirect_to(dashboard_contacts_path) && return if current_user && current_user.activated?
  end
  
  def approve_invitation
    invitation = Invitation.find_by_key session[:invitation_key]
    return unless invitation
    current_user.approve_invitation(invitation)
  rescue => e
    logger.error "Error in approving invitation: #{e}"
  ensure 
    session.delete :invitation_key
  end
  
  def register_on_meeting
    meeting = Meeting.find_by_id session[:registration_on_meeting_id]
    return unless meeting
    if meeting.register(candidate: current_user)
      flash[:success] = I18n.t('meeting.registration.success')
    else
      flash[:alert] = I18n.t('meeting.registration.error')
    end
    session[:return_to] = dashboard_meetings_path
  rescue => e
    logger.error "Error on meeting registration: #{e}"
    Rollbar.error(e)
    flash[:alert] = I18n.t('meeting.registration.error')
  ensure
    session.delete :registration_on_meeting_id
  end
  
  #def calculate_time_left_to_new_pin
  #  last_pin = @user.pins.last
  #  (last_pin.created_at + User::SMS_DELIVERY_DELAY_IN_MINUTES.minutes - Time.now).round
  #end  
end
