class Dashboard::Companies::Contacts::SubjectsController < DashboardController
  before_action :find_company
  before_action :find_contact
  
  respond_to :html, :json
       
  def new
    @subjects = @company.subjects
    respond_modal_with @subjects
  end
  
  def create
    subjects = @company.subjects.where(id: params[:subject_ids])
    subjects.each do |subject|
      next if @contact.company_subjects.include?(subject)
      @contact.company_subjects << subject
    end  
    respond_modal_with @contact, 
     location: dashboard_company_contact_path(@company, @contact)
  end
  
  def destroy
    subject = @contact.company_subjects.find params[:id]
    @contact.company_subjects.delete(subject) if subject
    redirect_to dashboard_company_contact_path(@company, @contact)
  end  
    
  private
  
  def find_company
    @company = Company.find params[:company_id]
    authorize @company, :manage?
  end  
  
  def find_contact
    @contact = @company.users.find_by_uid params[:contact_id]
  end
end
