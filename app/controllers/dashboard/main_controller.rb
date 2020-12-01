# frozen_string_literal: true

class Dashboard::MainController < DashboardController
  # before_action :redirect_to_room
  skip_before_action :ensure_user_activated?

  # GET /
  def index
    redirect_to(dashboard_login_path) && return unless current_user
    redirect_to current_user_default_url
  end
  
  def reload_location
    @alert = I18n.t("warn_session_reset")
  end  
end
