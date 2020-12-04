class Dashboard::Companies::Groups::MembersController < DashboardController
  before_action :find_company
  before_action :find_groups
  before_action :find_group
  before_action :find_member, only: :destroy
  
  respond_to :html, :json
       
  def index
    @members = @group.members
                     .includes(:group, user: [:company, 
                                              :company_group_memberships, 
                                              :company_groups])
    @members = @members.search_by_user_full_name(params[:search]) if params[:search].present?
    @members = @members.ordered
  end
  
  def get_applicants
    @applicants = @company.pupils
                          .includes(:company_group_memberships, 
                                    :company_groups,
                                    :company)
                          .ordered
    @group_users = @group.users.includes(:company)                                
    respond_modal_with @applicants                              
  end  
  
  def destroy
    @member.destroy
    redirect_to dashboard_company_group_members_path(@company, @group) 
  end  
    
  def bulk_create
    @group.add_members(params[:user_ids]) if params[:user_ids]
    redirect_to dashboard_company_group_members_path(@company, @group)
  end
  
  def bulk_destroy
    @group.delete_members(params[:user_ids]) if params[:user_ids]
    redirect_to dashboard_company_group_members_path(@company, @group)
  end
    
  private
  
  def find_company
    @company = Company.find params[:company_id]
    authorize @company, :manage?
  end  
  
  def find_groups
    @groups = @company.groups.ordered 
  end   
  
  def find_group
    @group = @company.groups.find params[:group_id]
  end
    
  def find_member
    @member = @group.members.find params[:id]
  end  

  def member_params
    params.require(:member).permit(:company_group_id, :user_id)
  end
end
