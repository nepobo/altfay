class DashboardApiController < ApplicationController
  before_action :check_user_presence

  private 
  
  def check_user_presence
    unless current_user.present?
      render json: {success: false, message: 'not authorized'}, status: 401
      return
    end
  end
  
end   
