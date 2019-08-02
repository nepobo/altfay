# frozen_string_literal: true

class Dashboard::SubscriptionsController < DashboardController
  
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
    subscription = current_user.pupil_subscriptions.find_by_id params[:id]
    if subscription.set_access_level(params[:access_level])
      render json: {success: true} , status: :ok 
    else
      render json: {success: false, error_message: t("subscription.update_access_level_error")}, status: :unprocessable_entity
    end  
  end

end
