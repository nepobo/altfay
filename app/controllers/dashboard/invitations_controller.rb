class Dashboard::InvitationsController < DashboardController
  skip_before_action :ensure_user_logged_in, only: :show

  def show
    @invitation = Invitation.find_by_key params[:id]
    unless @invitation
      flash[:alert] = I18n.t("invitation.unable_to_find_invitation")
      redirect_to(dashboard_root_path) && return
    end  
    if current_user && current_user.approve_invitation(@invitation)
      flash[:success] = I18n.t("invitation.was_successfully_approved", 
                                tutor_name: @invitation.tutor.full_name)
      redirect_to dashboard_root_path
    end
    session[:invitation_key] = params[:id]
  end
  
  def create
    invitation = current_user.invitations.new(invitation_params)
    if invitation.save && invitation.send_invitation
      flash[:success] = I18n.t("invitation.create_invitation_success")
    else
      flash[:alert] = I18n.t("invitation.create_invitation_error")
    end   
    redirect_back(fallback_location: dashboard_subscriptions_path)
  end
  
  protected
  
  
  def invitation_params
    params.require(:invitation).permit(:phone)
	end    
  
end
