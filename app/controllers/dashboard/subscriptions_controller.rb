# frozen_string_literal: true

class Dashboard::SubscriptionsController < DashboardController
  before_action :find_subscription, only: [:destroy, :update_access_level]
  
  def index
    @subscriptions = if params[:search] 
      current_user.pupil_subscriptions
                  .includes(:pupil)
                  .search_by_pupil_full_name(params[:search])
                  .ordered
                  .page(params[:page])
                  .per(10)
    else 
      current_user.pupil_subscriptions
                  .includes(:pupil)
                  .ordered
                  .page(params[:page])
                  .per(10)
    end              
  end
    
  def update_access_level
    respond_to :json
    if @subscription.set_access_level(params[:access_level])
      render json: {success: true} , status: :ok 
    else
      render json: {success: false, error_message: t("subscription.update_access_level_error")}, status: :unprocessable_entity
    end  
  end
  
  def destroy
    if @subscription.destroy
      flash[:success] = I18n.t("subscription.destroy_success", name: @subscription.pupil.full_name)
    else 
      flash[:alert] = I18n.t("subscription.destroy_error",  name: @subscription.pupil.full_name)
    end  
    redirect_to dashboard_subscriptions_path
  end
    
  private 
  
    def find_subscription
      @subscription = current_user.pupil_subscriptions.find_by_id params[:id]
    end
    
    def subscription_params
      params.require(:subscription).permit(:phone)
	  end
end
