class Tutor::Groups::MembersController < ApplicationController
  before_action :find_group
  before_action :find_member, only: [:show, :destroy]
  
  respond_to :html, :json
       
  def index
    @members = @group.members
                     .pupils
                     .includes(user: [:company, :page])
                     .ordered
    @members = @members.with_name_or_phone_number(params[:search]) if params[:search].present?
    @members = @members.ordered
  end
  
  def show
    @user = @member.user
  end  
  
  def get_applicants
    @applicants = current_user.contacts
                              .includes(:group_memberships, 
                                        :groups,
                                        :company)
                              .ordered
    @group_users = @group.users.includes(:company)                                
    respond_modal_with @applicants                              
  end
  
  def destroy
    @group.delete_members([@member.user.id])
    Notification::SendRemoveUserFromGroupJob.perform_async([@member.user.id], @group, current_user)
    redirect_to tutor_group_members_path(@group) 
  end  
    
  def bulk_create
    @group.add_members(params[:user_ids]) if params[:user_ids]
    Notification::SendAddUserToGroupJob.perform_async(params[:user_ids], @group, current_user) if params[:user_ids]
    redirect_to tutor_group_members_path(@group)
  end
  
  def bulk_destroy
    @group.delete_members(params[:user_ids]) if params[:user_ids]
    Notification::SendRemoveUserFromGroupJob.perform_async(params[:user_ids], @group, current_user)
    redirect_to tutor_group_members_path(@group)
  end
  
  def import
    if request.get?
      redirect_to tutor_group_members_path(@group)
      return
    end  
    
    @applicants = @group.applicants
    
    import = @group.members_imports.new(file: params[:file], 
                                        send_invitation: true)
    if import.save
      @result = import.perform
      flash.now[:success] = t('group_member.successfully_imported')
    else
      flash[:alert] = import.errors.full_messages.first
      redirect_to tutor_group_members_path(@group)
    end
  end 
  
  def export
    @members = @group.members.pupils.ordered
    respond_to do |format|
      format.xlsx {
        response.headers[
          'Content-Disposition'
        ] = "attachment; filename=#{[@group.name, I18n.t('group_member.members')].join(' ')}.xlsx"
      }
    format.html { redirect_to tutor_group_members_path(@group) }
    end
  end   
    
  private
    
  def find_group
    @group = current_user.all_groups.find params[:group_id]
  end
    
  def find_member
    @member = @group.members.find params[:id]
  end  

  def member_params
    params.require(:member).permit(:user_group_id, :user_id)
  end
end
