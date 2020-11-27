class Dashboard::Companies::Groups::SubjectsController < DashboardController
  before_action -> { authorize(:company_dashboard, :manage?) }
  before_action :find_company
  before_action :find_groups
  before_action :find_group
  before_action :find_subject, only: :destroy
  
  respond_to :html, :json
       
  def index
    @subjects = @group.subjects
  end
  
  def new
    @subject = @group.subjects.new
    @tutors = @company.tutors.ordered
    @subjects = @company.subjects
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
  
  def find_groups
    @groups = @company.groups.ordered 
  end   
  
  def find_group
    @group = @company.groups.find params[:group_id]
  end
    
  def find_subject
    @subject = @group.subjects.find params[:id]
  end  

  def subject_params
    params.require(:subject).permit(:group_id, :user_id, :company_subject_id)
  end
end
