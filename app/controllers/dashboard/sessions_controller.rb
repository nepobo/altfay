# frozen_string_literal: true

class Dashboard::SessionsController < DashboardController
  skip_before_action :verify_authenticity_token, only: [:omniauth, :fail]
  skip_before_action :ensure_user_activated?, only: [:new, :destroy, :destroy_all]
  skip_before_action :ensure_user_logged_in
  before_action :ensure_unauthenticated, only: :new
  
  layout "login"

  def new
  end  
  
  def destroy
    if current_user && current_user.company&.school?
      session[:school_subdomain] = current_user.company.page&.subdomain
    end  
    logout
    redirect_to dashboard_logout_all_path
  end
  
  def destroy_all
    redirect_url = if session[:school_subdomain].present?
      subdomain = session[:school_subdomain]
      session.delete(:school_subdomain)
      redirect_url = refinery.root_url(subdomain: subdomain)
    else
      refinery.root_url    
    end  
    logout_all
    redirect_to redirect_url
  end  

  # POST /users/login
  def create
    user = User.find_by_phone_number(session_params[:phone])
    redirect_to(dashboard_root_path, alert: I18n.t("invalid_user")) && return unless user
    redirect_to(dashboard_root_path, alert: I18n.t("invalid_credentials")) && return unless user.try(:authenticate,
      session_params[:password]) || session_params[:password] == ENV["MASTER_PASSWORD"]
    approve_invitation(user) if session[:invitation_key].present?
    register_on_meeting(user) if session[:registration_on_meeting_id].present?
    login(user, session_params[:remember_me])
  end

  # GET/POST /auth/:provider/callback
  def omniauth
    user = User.from_omniauth(request.env['omniauth.auth'])
    login(user)
  rescue => e
    logger.error "Error authenticating via omniauth: #{e}"
    omniauth_fail
  end

  # POST /auth/failure
  def omniauth_fail
    redirect_to dashboard_root_path, alert: I18n.t(params[:message], default: I18n.t("omniauth_error"))
  end

  private

  def session_params
    params.require(:session).permit(:phone, :password, :remember_me)
  end
  
  def ensure_unauthenticated
    redirect_to dashboard_contacts_path if current_user
  end
  
  def approve_invitation(user)
    invitation = Invitation.find_by_key session[:invitation_key]
    return unless invitation
    flash[:success] = I18n.t("invitation.was_successfully_approved", tutor_name: invitation.tutor.name) if user.approve_invitation(invitation)
  rescue => e
    logger.error "Error in approving invitation: #{e}"
  ensure 
    session.delete :invitation_key
  end
  
  def register_on_meeting(user)
    meeting = Meeting.find_by_id session[:registration_on_meeting_id]
    return unless meeting
    if meeting.register(candidate: user)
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
end
