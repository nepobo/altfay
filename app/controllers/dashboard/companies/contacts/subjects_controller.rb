class Dashboard::Companies::Contacts::SubjectsController < DashboardController
  before_action :find_company
  before_action :find_contacts
  before_action :find_contact
  before_action :find_subject, only: :destroy
  
  respond_to :html, :json
       
  def index
    @subjects = Company::Group::Subject.where(user_id: @contact.id)
  end
  
  def new
    @subject = Company::Group::Subject.new(user_id: @contact.id)
    @subjects = @company.subjects 
    @groups = @company.groups.ordered
    respond_modal_with @subject
  end
  
  def create
    School::AssignSchoolTutor.new(@company, @contact, subject_params).perform
    respond_modal_with @contact, 
     location: dashboard_company_contact_subjects_path(@company, @contact)
  end
  
  def destroy
    @subject.destroy
    redirect_to dashboard_company_contact_subjects_path(@company, @contact)
  end  
    
  private
  
  def find_company
    @company = Company.find params[:company_id]
  end  
  
  def find_contacts
    @base_scope = if params[:role] == "tutor" 
      @company.tutors.ordered
    elsif params[:role] == "pupil"
      @company.pupils.ordered
    else
      @company.users.ordered
    end      
    @grouped_contacts = @base_scope.group_by { |c| c.first_name.first } 
  end   
  
  def find_contact
    @contact = @company.users.find_by_uid params[:contact_id]
  end
    
  def find_subject
    @subject = Company::Group::Subject.where(user_id: @contact.id)
                                      .find params[:id]
  end  

  def subject_params
    params.require(:subject).permit(subject_ids: [], group_ids: [])
  end
end
