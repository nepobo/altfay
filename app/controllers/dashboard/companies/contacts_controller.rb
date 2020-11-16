class Dashboard::Companies::ContactsController < DashboardController
  before_action :find_company
  before_action :find_contacts
    
  def index
    @contact = @base_scope.first                                       
  end
  
  def show
    @contact = @company.users.find_by_uid params[:id]
  end
  
  private 
  
  def find_company
    @company = Company.find_by_id params[:company_id] 
  end
  
  def find_contacts
    @base_scope = if params[:role] == "tutor" 
      @company.tutors.ordered
    elsif params[:role] == "pupil"
      @company.pupils.ordered
    else
      @company.users.ordered
    end      
    @base_scope = @base_scope.search_by_full_name(params[:search]) if params[:search]
    @grouped_contacts = @base_scope.group_by { |c| c.first_name.first } 
  end    

end  
