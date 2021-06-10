class InvitationsController < ApplicationController
  skip_before_action :ensure_user_logged_in, only: :show

  respond_to :html, :json

  def show
    @invitation = Invitation.active.find_by_key params[:id]
    unless @invitation
      flash[:alert] = t('invitation.unable_to_find_invitation')
      redirect_to(root_path) && return
    end  
    if current_user
      Invitation::Approval.new(current_user, @invitation).perform
      flash[:success] = t('invitation.was_successfully_approved', 
                          tutor_name: @invitation.tutor.full_name)
      redirect_to(root_path) && return
    end
    session[:invitation_key] = params[:id]
  end
    
  def get_invitation_link
    @invitation = current_user.invitations
                              .create({group_id: params[:group_id],
                                       company_id: params[:company_id],
                                       mode: Invitation.modes[:by_link]})
    respond_modal_with @invitation
  end
end
