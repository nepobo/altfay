class Api::V1::InvitationsController < DashboardApiController
  
  def create
    puts invitation_params
    
    invitation_service = Invitation::InvitingByPhone.new(current_user, 
                                                         invitation_params)
                                                         
    if invitation_service.perform 
      render json: {success: true}
    else
      render json: {success: false, error: invitation_service.error_message} 
    end
  end
  
  private 
  
  def invitation_params
    params.require(:invitation)
          .permit(:phone, :email, :group_id, :company_id, 
                  :company_group_id, :role)
  end    

end  