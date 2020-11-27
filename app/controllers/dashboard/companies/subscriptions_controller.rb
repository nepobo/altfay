class Dashboard::Companies::SubscriptionsController < DashboardController
  before_action -> { authorize(:company_dashboard, :manage?) }
  before_action :find_company
  
  def index
    base_scope = @company.subscribers.ordered
    base_scope = base_scope.search_by_full_name(params[:search]) if params[:search]  
    @contact = base_scope.first
    @grouped_contacts = base_scope.group_by { |c| c.full_name.first }                                        
  end
  
  def show
    @contact = @company.subscribers.find_by_uid params[:id]
    respond_to do |format|
      format.html { redirect_to dashboard_company_subscriptions_path(@company) }
      format.js
    end  
  end
  
  def create
    @subscription = @company.add_subscriber(current_user)
    respond_to do |format|
      format.js
    end 
  end  
  
  private 
  
    def find_company
      @company = Company.find_by_id params[:company_id] 
    end  

end  
