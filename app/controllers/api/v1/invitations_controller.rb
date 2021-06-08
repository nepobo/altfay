class Api::V1::InvitationsController < DashboardApiController
  
  def create    
    invitation_service = if invitation_params[:email].present? 
      Invitation::InvitingByEmail.new(current_user, invitation_params)
    else
      Invitation::InvitingByPhone.new(current_user, invitation_params)
    end  
                                                         
    if invitation_service.perform 
      render json: {success: true}
    else
      render json: {success: false, error: invitation_service.error_message} 
    end
  end
  
  private 
  
  def invitation_params
    params.require(:invitation).permit(:phone, :email, :group_id, :company_id)
  end    

end  