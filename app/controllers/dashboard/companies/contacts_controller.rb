class Dashboard::Companies::ContactsController < DashboardController
  before_action :find_company
    
  def index
    if current_user.school_admin? 
      redirect_to tutors_dashboard_company_contacts_path(@company)
    else
      redirect_to dashboard_company_employees_path(@company)
    end    
    #@contact = @company.users.ordered.first                                      
  end
  
  def tutors
    tutors = @company.tutors.includes(:company, :page).ordered
    tutors = tutors.search_by_full_name(params[:search]) if params[:search]
    @contact = tutors.first  
    @grouped_contacts = tutors.group_by { |c| c.full_name.first } 
  end
  
  def pupils
    pupils = @company.pupils.includes(:company, :page).ordered
    pupils = pupils.search_by_full_name(params[:search]) if params[:search]
    @contact = if params[:pupil_id].present? 
      pupils.find_by_uid params[:pupil_id]
    else  
      pupils.first  
    end
    @grouped_contacts = pupils.group_by { |c| c.full_name.first } 
  end    
  
  def show
    @contact = @company.users.find_by_uid params[:id]
    base_scope = if @contact.school_pupil? 
      @company.pupils.includes(:company, :page).ordered
    else
      @company.tutors.includes(:company, :page).ordered
    end
    base_scope = base_scope.search_by_full_name(params[:search]) if params[:search]
    @grouped_contacts = base_scope.group_by { |c| c.full_name.first }
  end
  
  def show_pupil
    @contact = @company.users.find_by_uid params[:id]
  end  
  
  private 
  
  def find_company
    @company = Company.find_by_id params[:company_id] 
    authorize @company, :manage?
  end

end  
