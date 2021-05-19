class Api::V1::FirebaseRegistrationsController < ApplicationController
  skip_before_action :verify_authenticity_token
  skip_before_action :ensure_user_logged_in
  skip_before_action :ensure_user_activated?
  skip_before_action :set_locale
  skip_before_action :check_subdomain
    
  def create
    authorize
    
    user = User.where(remember_token: registrations_params[:remember_token]).first
        
    if user &&
       registrations_params[:firebase_id].present? &&
       user.update_attributes(firebase_id: registrations_params[:firebase_id], 
                              app_registered_at: Time.current)
       render json: {success: true}, status: 200                        
    else
       render json: {success: false, message: 'Unable to update'}, status: 422
    end
  end  

  private 
  
  def authorize
    unless request.headers['Authorization'] == 'altfayFirebase'
      render(json: {success: false, message: 'not authorized'}, status: 401) && return
    end
  end
  
  def registrations_params
    params.require(:firebase_registration).permit(:firebase_id, :remember_token)
  end  
  
end   