class AccountActivationsController < ApplicationController
  include Verifier

  before_action :ensure_unauthenticated
  before_action :find_user_by_token, only: :edit
  skip_before_action :ensure_user_activated?
  skip_before_action :ensure_user_logged_in

  def new
    unless current_user.allowed_to_send_new_pin_for_action?('activate_account')
      redirect_to account_activation_verify_code_path
      return
    end
  end

  # GET /account_activations/edit
  def edit
    if @user && !@user.email_verified?
      @user.activate
      flash[:success] = I18n.t('verify.activated')
    else
      flash[:alert] = I18n.t("verify.invalid")
    end
    redirect_to root_path
  end


  def request_code
    sms = SmsService.new({ user: current_user,
                           action_type: 'activate_account' })

    if sms.perform
      redirect_to account_activation_verify_code_path
    else
      flash[:alert] = sms.error_message
      redirect_to account_activation_path(current_user)
    end
  end

  def submit_code
    unless request.post?
      redirect_to account_activation_verify_code_path
      return
    end

    v = PinValidator.new(params[:code], current_user)

    if v.perform
      current_user.activate
      flash[:success] = t('verify.activated')
      approve_invitation if session[:invitation_key].present?
      register_on_meeting if session[:registration_on_meeting_id].present?
      redirect_to return_to_url(current_user)
    else
      flash[:alert] = v.error_message
      redirect_to account_activation_verify_code_path
    end
  end

  private

  def find_user_by_token
    unless params[:token].present?
      flash[:alert] = I18n.t("verify.invalid")
      redirect_to(root_path) and return
    end
    @user = User.find_by!(activation_digest: User.hash_token(params[:token]))
  end

  def find_user_by_digest
    @user = User.find_by!(activation_digest: params[:digest])
  end

  def ensure_unauthenticated
    redirect_to(root_path) && return if current_user&.email_verified?
  end

  def approve_invitation
    invitation = Invitation.find_by_key session[:invitation_key]
    return unless invitation
    InvitationManager::Approval.new(current_user, invitation).perform
  rescue => e
    logger.error "Error in approving invitation: #{e}"
  ensure
    session.delete :invitation_key
  end

  def register_on_meeting
    meeting = Meeting.find_by_id session[:registration_on_meeting_id]
    return unless meeting
    if meeting.register(candidate: current_user)
      flash[:success] = t('meeting.registration.success')
    else
      flash[:alert] = t('meeting.registration.error')
    end
    session[:return_to] = meetings_path
  rescue => e
    logger.error "Error on meeting registration: #{e}"
    Rollbar.error(e)
    flash[:alert] = t('meeting.registration.error')
  ensure
    session.delete :registration_on_meeting_id
  end

  #def calculate_time_left_to_new_pin
  #  last_pin = @user.pins.last
  #  (last_pin.created_at + 2.minutes - Time.now).round
  #end
end
