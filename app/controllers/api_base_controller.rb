class ApiBaseController < ApplicationController
  skip_before_action :verify_authenticity_token
  skip_before_action :ensure_user_logged_in
  skip_before_action :ensure_user_activated?
  skip_before_action :set_locale
  
  before_action :authorize

  private 
  
  def authorize
    unless request.headers['Authorization'] == ENV["MEDIA_SERVER_API_KEY"]
      render json: {success: false, message: 'not authorized'}, status: 401
      return
    end
  end
  
end   
