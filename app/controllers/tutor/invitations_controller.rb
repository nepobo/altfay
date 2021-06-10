class Tutor::InvitationsController < ApplicationController
  before_action :find_invitation, only: [ :show, 
                                          :edit, 
                                          :update, 
                                          :destroy,
                                          :users ]
  
  def index
    authorize Invitation, :index?
    @invitations = current_user.invitations
                               .invite_by_link
                               .ordered
                               .page(params[:page] || 1)
                               .per(8)
  end
  
  def show
  end  
  
  def new
    @invitation = current_user.invitations
                              .new(mode: Invitation.modes[:by_link])
    @invitation.group_id = params[:group_id] if params[:group_id].present?                          
  end
  
  def create
    @invitation = current_user.invitations.new(invitation_params)
    if @invitation.save
      flash[:success] = t('.created')
      redirect_to tutor_invitation_path(@invitation)
    else
      render :new, status: 422
    end 
  end
  
  def edit
  end
  
  def update
    authorize @invitation
    if @invitation.update_attributes(invitation_params)
      flash[:success] = t('.updated')
      redirect_to tutor_invitation_path(@invitation)
    else
      render :edit, status: 422
    end    
  end
  
  def destroy
    authorize @invitation
    @invitation.destroy
    redirect_to tutor_invitations_path
  end
  
  def users
    @search = params[:search]
    base_scope = @invitation.invitation_users
                            .ordered
                            .includes(:user)                               
    base_scope = base_scope.search_by_user_name(@search) if @search                               
    @invitation_users = base_scope.page(params[:page] || 1).per(8)                               
  end    
  
  private
  
  def find_invitation
    @invitation = current_user.invitations
                              .invite_by_link
                              .find params[:id]
  end  
  
  def invitation_params
    params.require(:invitation).permit(:group_id, :expires_at, :mode)
  end
end  