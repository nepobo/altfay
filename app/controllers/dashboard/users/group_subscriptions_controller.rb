class Dashboard::Users::GroupSubscriptionsController < DashboardController
  before_action :find_group
  before_action :find_subscription, only: [:edit, :show, :update, :destroy]
  breadcrumb I18n.t("group.groups"), :dashboard_groups_path
  breadcrumb -> { User::Group.find_by_id(params[:group_id]).try(:name) }, 
             -> { dashboard_group_path(@group) }
       
  def index
    @subscriptions = @group.subscriptions#.ordered
    #@time_stamps = @time_stamps.find_by_title(params[:search]) if params.key?(:search)
    @subscriptions = @subscriptions.page(params[:page]).per(10)
  end
  
  def new
    @subscription = @group.subscriptions.new
  end
  
  def edit
  end
  
  def show
  end  
  
  def create
    @subscription = @group.subscriptions.new(subscription_params)
    if @subscription.save
      flash[:success] = I18n.t("group.subscriptions.create_success")
      redirect_to dashboard_group_subscriptions_path(@group)
    else
      flash.now[:error] = I18n.t("group.subscriptions.create_error")
      render :new
    end    
  end
  
  def update
    if @subscription.update_attributes(subscription_params)
      flash[:success] = I18n.t("group.subscriptions.update_success")
      redirect_to dashboard_group_subscriptions_path(@group)
    else
      flash.now[:error] = I18n.t("group.subscriptions.update_error")
      render :edit 
    end
  end  
  
  def destroy
    if @subscription.destroy
      flash[:success] = I18n.t("group.subscriptions.destroy_success")
    else
      flash[:success] = I18n.t("group.subscriptions.destroy_error")
    end
    redirect_to dashboard_video_subscriptions_path(@group)
  end          

  private
  
    def find_group
      @group = current_user.groups.find params[:group_id]
    end
    
    def find_subscription
      @subscription = @video.subscriptions.find params[:id]
    end  

    def subscription_params
      params.require(:subscription).permit(:user_group_id, :subscription_id)
    end
end
