class Dashboard::Companies::SubscriptionsController < DashboardController
  before_action :find_company
  
  def index
    base_scope = @company.subscriptions
    base_scope = base_scope.search_by_pupil_full_name(params[:search]) if params[:search]
    @subscriptions = base_scope.ordered
                               .page(params[:page])
                               .per(10)             
  end
  
  private 
  
    def find_company
      @company = Company.find_by_id params[:company_id] 
    end  

end  