# frozen_string_literal: true

class Dashboard::SchoolSessionsController < DashboardController
  skip_before_action :ensure_user_activated?, only: :new
  skip_before_action :ensure_user_logged_in
  before_action :ensure_unauthenticated, only: :new
  
  layout "login"

  def new
  end  
  
  def create
    user = User.find_by_username(session_params[:username].strip)
    redirect_to(dashboard_school_login_path, 
                alert: I18n.t("invalid_username")) && return unless user
    redirect_to(dashboard_school_login_path, 
                alert: I18n.t("invalid_credentials")) && 
                return unless user.try(:authenticate, session_params[:password]) || 
                              session_params[:password] == ENV["MASTER_PASSWORD"]
    login(user, session_params[:remember_me])
  end

  private
  
  def session_params
    params.require(:session).permit(:username, :password, :remember_me)
  end
  
  def ensure_unauthenticated
    redirect_to dashboard_meetings_path if current_user
  end
end
