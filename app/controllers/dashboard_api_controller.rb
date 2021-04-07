class DashboardApiController < ApplicationController
  #skip_before_action :verify_authenticity_token
  skip_before_action :ensure_user_logged_in
  skip_before_action :ensure_user_activated?
  skip_before_action :check_subdomain
  #skip_before_action :set_locale
  before_action :check_user_presence

  private 
  
  def check_user_presence
    unless current_user.present?
      render json: {success: false, message: 'not authorized'}, status: 401
      return
    end
  end
  
end   
