class InvitationsController < ApplicationController
  before_action :find_invitation, only: [:approve, :refuse]
  skip_before_action :ensure_user_logged_in, only: :show

  respond_to :html, :json

  def show
    @invitation = Invitation.find_by_key params[:id]
    unless @invitation
      flash[:alert] = I18n.t("invitation.unable_to_find_invitation")
      redirect_to(root_path) && return
    end  
    if current_user
      Invitation::Approval.new(current_user, @invitation).perform
      flash[:success] = I18n.t("invitation.was_successfully_approved", 
                                tutor_name: @invitation.tutor.full_name)
      redirect_to(root_path) && return
    end
    session[:invitation_key] = params[:id]
  end
  
  def create
    invitation_service = Invitation::InvitingByPhone.new(current_user, 
                                                         invitation_params)
    if invitation_service.perform
      flash[:success] = I18n.t("invitation.create_invitation_success")
    else
      flash[:alert] = invitation_service.error_message 
    end   
    redirect_back(fallback_location: tutor_contacts_path)
  end
  
  def get_invitation_link
    @invitation = current_user.invitations
                              .create({group_id: params[:group_id],
                                       company_id: params[:company_id],
                                       mode: Invitation.modes[:by_link]})
    respond_modal_with @invitation
  end
  
  def approve
    if @invitation && current_user.approve_invitation(@invitation)
      flash[:success] = I18n.t("invitation.approve_success")
    else
      flash[:alert] = I18n.t("invitation.approve_error")
    end
    redirect_back(fallback_location: tutor_contacts_path)
  end
  
  def refuse
    current_user.refuse_invitation(@invitation)
    redirect_back(fallback_location: tutor_contacts_path)
  end  
  
  protected
    
    def invitation_params
      params.require(:invitation).permit(:phone, :group_id)
	  end
    
    def find_invitation
      @invitation = Invitation.where(user_id: current_user.id).first
    end
end
