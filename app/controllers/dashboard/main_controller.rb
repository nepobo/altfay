# frozen_string_literal: true

class Dashboard::MainController < DashboardController
  # before_action :redirect_to_room
  skip_before_action :ensure_user_activated?

  # GET /
  def index
    redirect_to(dashboard_login_path) && return unless current_user
    url = if current_user.company_admin? && current_user.interface_admin?
      dashboard_company_subscriptions_path(current_user.curated_company)
    else  
      dashboard_contacts_url
    end 
    redirect_to url
  end
end
