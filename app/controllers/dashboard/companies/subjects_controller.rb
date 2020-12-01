class Dashboard::Companies::SubjectsController < DashboardController
  before_action :find_subjects
  before_action :find_subject, only: [:show, :edit, :update, :destroy]
  
  layout "dashboard/application_nosidebar"
    
  respond_to :html, :json, :xlsx
  
  def index
  end
  
  def new
    @subject = @company.subjects.new
    respond_modal_with @subject
  end
  
  def edit
    respond_modal_with @subject
  end
  
  def show
  end  
  
  def create
    @subject= @company.subjects.new(subject_params)
    
    if @subject.save
      flash[:success] = I18n.t("subject.create_subject_success")
    else
      flash.now[:alert] = I18n.t("subject.create_subject_error")
    end
    respond_modal_with @subject, location: dashboard_company_subjects_path(@company)    
  end
  
  def update
    if @subject.update_attributes(subject_params)
      flash[:success] = I18n.t("subject.update_subject_success")
    else
      flash.now[:alert] = I18n.t("subject.update_subject_error")
    end
    respond_modal_with @subject, location: dashboard_company_subjects_path(@company)
  end  
  
  def destroy
    @subject.destroy
    redirect_to dashboard_company_subjects_path(@company)
  end
         
  private
    
    def find_subjects
      @company = Company.find_by_id params[:company_id]
      authorize @company, :manage? 
      @subjects = @company.subjects.ordered 
    end  
  
    def find_subject
      @subject = @company.subjects.find params[:id]
    end

    def subject_params
      params.require(:subject).permit(:title)
    end
end
