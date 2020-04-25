class Dashboard::Users::Groups::MembersController < DashboardController
  before_action :find_group
  #breadcrumb I18n.t("group.groups"), :dashboard_groups_path
  #breadcrumb -> { User::Group.find_by_id(params[:group_id]).try(:name) }, 
  #           -> { dashboard_group_path(@group) }
       
  def index
    @members = @group.members
    @members = @members.search_by_user_full_name(params[:search]) if params[:search].present?
    @members = @members.ordered  
    @applicants = @group.applicants
    @members = @members.page(params[:page]).per(10)
  end
  
  def bulk_create
    @group.add_members(params[:user_ids]) if params[:user_ids]
    redirect_to dashboard_group_members_path(@group)
  end
  
  def bulk_destroy
    members = @group.members.where(id: params[:member_ids])
    members.destroy_all
    redirect_to dashboard_group_members_path(@group)
  end
  
  def import
    if request.get?
      redirect_to dashboard_group_members_path(@group)
      return
    end  
    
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
    
  private
  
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
