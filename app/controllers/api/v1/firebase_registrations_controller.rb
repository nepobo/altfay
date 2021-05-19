class Api::V1::FirebaseRegistrationsController < ActionController::Base
    
  def create
    authorize
    
    user = User.where(remember_token: params[:remember_token]).first
    
    unless user
      render json: {success: false, message: 'user not found'}, status: 404
      return
    end
    
    if params[:firebase_id] &&
       user.update_attributes(firebase_id: params[:firebase_id], 
                              app_registered_at: Time.current)
       render json: {success: true}, status: 200                        
    else
       render json: {success: false, message: 'Unable to update user'}, status: 422
    end
  end  

  private 
  
  def authorize
    unless request.headers['Authorization'] == 'altfayFirebase'
      render json: {success: false, message: 'not authorized'}, status: 401
      return
    end
  end
  
end   