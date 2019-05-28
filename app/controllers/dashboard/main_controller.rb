# frozen_string_literal: true

class Dashboard::MainController < DashboardController
  # before_action :redirect_to_room
  skip_before_action :ensure_user_activated?

  # GET /
  def index
    redirect_to(dashboard_room_path(current_user.main_room)) && return if current_user
    redirect_to dashboard_login_path 
  end
end
