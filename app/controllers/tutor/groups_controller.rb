class Tutor::GroupsController < ApplicationController
  before_action :find_groups
  before_action :find_group, only: [:show, :edit, :update, :destroy]
    
  respond_to :html, :json, :xlsx
    
  def index
    @total_groups = @groups.size
    @groups = paginate_groups(@groups)
  end
  
  def my_groups
    @groups = @groups.own
    @total_groups = @groups.size
    @groups = paginate_groups(@groups)
  end
  
  def company_groups
    @groups = @groups.assigned_by_company
    @total_groups = @groups.size
    @groups = paginate_groups(@groups)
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
    #respond_to do |format|
    #  format.html { redirect_to tutor_groups_path }
    #  format.js
    #end 
  end  
  
  def create
    @group= current_user.groups.new(group_params)
    authorize @group
    
    if @group.save
      flash[:success] = I18n.t("group.create_group_success")
    else
      flash.now[:alert] = I18n.t("group.create_group_error")
    end
    respond_modal_with @group, location: tutor_group_path(@group)    
  end
  
  def update
    authorize @group
    if @group.update_attributes(group_params)
      flash[:success] = I18n.t("group.update_group_success")
    else
      flash.now[:alert] = I18n.t("group.update_group_error")
    end
    respond_modal_with @group, location: tutor_group_path(@group)
  end  
  
  def destroy
    authorize @group
    if @group.destroy
      flash[:success] = I18n.t("group.destroy_group_success")
    else
      flash[:success] = I18n.t("document.destroy_group_error")
    end
    redirect_to tutor_groups_path
  end
         
  private
    
  def find_groups
    @groups = current_user.groups.ordered
    @all_groups = @groups
    @search = params[:search]
  end  
  
  def find_group
    @group = current_user.groups.find params[:id]
  end
  
  def paginate_groups(groups)
    if @search.present?
      groups.with_name(@search).ordered
    else
      groups.ordered.page(params[:page] || 1).per(24)
    end
  end    

  def group_params
    params.require(:group).permit(:name, :description)
  end

end
