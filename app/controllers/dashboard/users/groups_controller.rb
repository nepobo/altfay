class Dashboard::Users::GroupsController < DashboardController
  before_action :find_group, only: [:show, :edit, :update, :destroy]
  breadcrumb I18n.t("group.groups"), :dashboard_groups_path, except: [:index, :show]
  
  layout "dashboard/groups"
  
  respond_to :html, :json, :xlsx
  
  def index
    @groups = current_user.groups.ordered 
    @groups = @groups.find_by_name(params[:search]) if params.key?(:search)
    @group = @groups.first
  end
  
  def new
    @group = current_user.groups.new
    authorize @group
    respond_modal_with @group
  end
  
  def edit
    respond_modal_with @group
  end
  
  def show
    respond_to do |format|
      format.html { redirect_to dashboard_groups_path }
      format.js
    end 
  end  
  
  def create
    @group= current_user.groups.new(group_params)
    authorize @group
    
    if @group.save
      flash[:success] = I18n.t("group.create_group_success")
    else
      flash.now[:alert] = I18n.t("group.create_group_error")
    end
    respond_modal_with @group, location: dashboard_groups_path    
  end
  
  def update
    authorize @group
    if @group.update_attributes(group_params)
      flash[:success] = I18n.t("group.update_group_success")
    else
      flash.now[:alert] = I18n.t("group.update_group_error")
    end
    respond_modal_with @group, location: dashboard_groups_path
  end  
  
  def destroy
    authorize @group
    if @group.destroy
      flash[:success] = I18n.t("group.destroy_group_success")
    else
      flash[:success] = I18n.t("document.destroy_group_error")
    end
    redirect_to dashboard_groups_path
  end
         
  private
  
    def find_group
      @group = current_user.groups.find params[:id]
    end  

    def group_params
      params.require(:group).permit(:name, :description)
    end

end
