# frozen_string_literal: true

class Dashboard::SessionsController < DashboardController
  skip_before_action :verify_authenticity_token, only: [:omniauth, :fail]
  skip_before_filter :ensure_user_activated?, only: [:new, :destroy]
  before_filter :ensure_unauthenticated, only: :new

  def new
  end  
  
  # GET /users/logout
  def destroy
    logout
    redirect_to after_logout_url
  end

  # POST /users/login
  def create
    user = User.find_by(email: session_params[:email], provider: @user_domain)
    redirect_to(dashboard_root_path, alert: I18n.t("invalid_user")) && return unless user
    redirect_to(dashboard_root_path, alert: I18n.t("invalid_login_method")) && return unless user.greenlight_account?
    redirect_to(dashboard_root_path, alert: I18n.t("invalid_credentials")) && return unless user.try(:authenticate,
      session_params[:password])
    login(user)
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
    params.require(:session).permit(:email, :password)
  end
  
  def ensure_unauthenticated
    redirect_to dashboard_room_path(current_user.main_room) if current_user
  end
end
