class Dashboard::Companies::EmployeesController < DashboardController
  before_action -> { authorize(:company_dashboard, :manage?) }
  before_action :find_company
    
  def index
    base_scope = @company.users.ordered
    base_scope = base_scope.search_by_full_name(params[:search]) if params[:search]  
    @employee = base_scope.first
    @grouped_employees = base_scope.group_by { |e| e.full_name.first }                                        
  end
  
  def show
    @employee = @company.users.find_by_uid params[:id]
    respond_to do |format|
      format.html { redirect_to dashboard_company_employees_path(@company) }
      format.js
    end  
  end
  
  private 
  
    def find_company
      @company = Company.find_by_id params[:company_id] 
    end  

end  
