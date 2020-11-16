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
    @tutors = @company.tutors.ordered
    @subjects = @contact.company_subjects #@company.subjects
    #authorize @subject
    respond_modal_with @subject
  end
  
  def create
    @subject = @group.subjects.new(subject_params)
    #authorize @subject
    if @subject.save
      flash[:success] = I18n.t("subject.create_subject_success")
    else
      flash[:alert] = I18n.t("subject.create_subject_error")
    end
    respond_modal_with @subject, location: dashboard_company_group_subjects_path(@company, @group)
  end
  
  def destroy
    #authorize @subject
    @subject.destroy
    redirect_to dashboard_company_group_subjects_path(@company, @group)
  end  
    
  private
  
  def find_company
    @company = Company.find params[:company_id]
  end  
  
  def find_contacts
    @contacts = @company.users.ordered 
    @grouped_contacts = @contacts.group_by { |c| c.first_name.first }  
  end   
  
  def find_contact
    @contact = @contacts.find_by_uid params[:contact_id]
  end
    
  def find_subject
    @subject = Company::Group::Subject.where(user_id: @contact.id)
                                      .find params[:id]
  end  

  def subject_params
    params.require(:subject).permit(:company_subject_id, group_ids: [])
  end
end
