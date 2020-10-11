class Dashboard::Companies::ContactsController < DashboardController
  before_action :find_company
    
  def index
    base_scope = if params[:role] == "tutor" 
      @company.tutors.ordered
    elsif params[:role] == "pupil"
      @company.pupils.ordered
    else
      @company.users.ordered
    end      
    base_scope = base_scope.search_by_full_name(params[:search]) if params[:search]  
    @contact= base_scope.first
    @grouped_contacts = base_scope.group_by { |c| c.first_name.first }                                        
  end
  
  def show
    @contact = @company.users.find_by_uid params[:id]
    respond_to do |format|
      format.html { redirect_to dashboard_company_contacts_path(@company) }
      format.js
    end  
  end
  
  private 
  
    def find_company
      @company = Company.find_by_id params[:company_id] 
    end  

end  
