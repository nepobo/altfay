class Dashboard::Companies::GroupsController < DashboardController
  before_action :find_groups
  before_action :find_group, only: [:show, :edit, :update, :destroy]
    
  respond_to :html, :json, :xlsx
  
  def index
    @groups = @groups.with_name(params[:search]) if params.key?(:search)
    #don't want to show wrong group as active so for a search action there is no need to find current group
    @group = @groups.first unless request.xhr?
  end
  
  def new
    @group = current_user.groups.new
    respond_modal_with @group
  end
  
  def edit
    respond_modal_with @group
  end
  
  def show
    #respond_to do |format|
    #  format.html { redirect_to dashboard_groups_path }
    #  format.js
    #end 
  end  
  
  def create
    @group= @company.groups.new(group_params)
    
    if @group.save
      flash[:success] = I18n.t("group.create_group_success")
    else
      flash.now[:alert] = I18n.t("group.create_group_error")
    end
    respond_modal_with @group, location: dashboard_company_group_path(@company, @group)    
  end
  
  def update
    if @group.update_attributes(group_params)
      flash[:success] = I18n.t("group.update_group_success")
    else
      flash.now[:alert] = I18n.t("group.update_group_error")
    end
    respond_modal_with @group, location: dashboard_company_group_path(@company, @group)
  end  
  
  def destroy
    if @group.destroy
      flash[:success] = I18n.t("group.destroy_group_success")
    else
      flash[:success] = I18n.t("document.destroy_group_error")
    end
    redirect_to dashboard_company_groups_path(@company)
  end
         
  private
    
    def find_groups
      @company = Company.find_by_id params[:company_id]
      authorize @company, :manage? 
      @groups = @company.groups.ordered 
    end  
  
    def find_group
      @group = @company.groups.find params[:id]
    end

    def group_params
      params.require(:group).permit(:name, :description)
    end
end
