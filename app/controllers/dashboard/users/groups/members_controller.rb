class Dashboard::Users::Groups::MembersController < DashboardController
  before_action :find_groups
  before_action :find_group
  before_action :find_member, only: :destroy
  
  respond_to :html, :json
       
  def index
    @members = @group.members.includes(user: [:company, :page])
    @members = @members.with_name_or_phone_number(params[:search]) if params[:search].present?
    @members = @members.ordered
  end
  
  def get_applicants
    @applicants = current_user.contacts
                              .includes(:company_group_memberships, 
                                        :company_groups,
                                        :company)
                              .ordered
    @group_users = @group.users.includes(:company)                                
    respond_modal_with @applicants                              
  end
  
  def destroy
    @group.delete_members([@member.user.id])
    redirect_to dashboard_group_members_path(@group) 
  end  
    
  def bulk_create
    @group.add_members(params[:user_ids]) if params[:user_ids]
    redirect_to dashboard_group_members_path(@group)
  end
  
  def bulk_destroy
    @group.delete_members(params[:user_ids]) if params[:user_ids]
    redirect_to dashboard_group_members_path(@group)
  end
  
  def import
    if request.get?
      redirect_to dashboard_group_members_path(@group)
      return
    end  
    
    @applicants = @group.applicants
    
    import = @group.members_imports.new(file: params[:file], 
                                        send_invitation: params[:send_invitation])
    if import.save
      @result = import.perform
      flash.now[:success] = I18n.t("group_member.successfully_imported")
    else
      flash[:alert] = import.errors.full_messages.first
      redirect_to dashboard_group_members_path(@group)
    end
  end 
  
  def export
    @members = @group.members.ordered
    respond_to do |format|
      format.xlsx {
        response.headers[
          'Content-Disposition'
        ] = "attachment; filename=#{[@group.name, I18n.t('group_member.members')].join(' ')}.xlsx"
      }
    format.html { redirect_to dashboard_group_members_path(@group) }
    end
  end   
    
  private
  
  def find_groups
    @groups = current_user.groups.ordered 
  end   
  
  def find_group
    @group = current_user.groups.find params[:group_id]
  end
    
  def find_member
    @member = @group.members.find params[:id]
  end  

  def member_params
    params.require(:member).permit(:user_group_id, :user_id)
  end
end
