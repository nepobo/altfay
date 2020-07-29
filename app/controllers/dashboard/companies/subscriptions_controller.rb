class Dashboard::Companies::SubscriptionsController < DashboardController
  before_action :find_company
  
  def index
    base_scope = @company.subscriptions
    base_scope = base_scope.search_by_pupil_full_name(params[:search]) if params[:search]
    @subscriptions = base_scope.ordered
                               .page(params[:page])
                               .per(10)             
  end
  
  def create
    @subscription = @company.add_subscriber(current_user)
    respond_to do |format|
      #format.html do
      #  flash[:success] = t("frontend.personal_page.subscription.success_modal_title")
      #  redirect_to refinery.root_url(subdomain: tutor.page.subdomain)
      #end  
      format.js
    end 
  end  
  
  private 
  
    def find_company
      @company = Company.find_by_id params[:company_id] 
    end  

end  