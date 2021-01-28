class Dashboard::Companies::UsersController < DashboardController
  before_action :find_company
  before_action :find_user, except: [:new, :create]
    
  respond_to :html, :json, :xlsx
  
  def new
    @registration = SchoolRegistration.new
    @role = params['role']
    @groups = @company.groups.ordered
    respond_modal_with @registration
  end
  
  def edit
    respond_modal_with @user
  end
  
  def create
    policy(User).create?
    @registration = SchoolRegistration.new(registration_params)
    @role = registration_params[:company_role]
    @groups = @company.groups.ordered
	  if @registration.register
      flash[:success] = I18n.t("user.create_success")
      location = if @registration.user.tutor? 
        dashboard_company_contact_path(@company, @registration.user) 
      else
        pupils_dashboard_company_contacts_path(@company, pupil_id: @registration.user)
      end    
    else
      flash.now[:alert] = I18n.t("user.create_error")
      location = dashboard_company_contacts_path(@company) 
    end
    respond_modal_with @registration, location: location   
  end
  
  def update
    authorize @user
    if @user.update_attributes(user_params)
      flash[:success] = I18n.t("user.update_user_success")
    else
      flash.now[:alert] = I18n.t("user.update_user_error")
    end
    respond_modal_with @user, location: dashboard_company_contacts_path(@company)
  end  
           
  private
    
    def find_company
      @company = Company.find_by_id params[:company_id]
    end  
  
    def find_user 
      @user = @company.users.find params[:id]
    end  

    def registration_params
      params.require(:registration)
            .permit(:first_name, :last_name, :password, :password_confirmation,
                    :time_zone, :username, :language, :company_id, :company_group_id,
                    :company_role, :accepted_terms, group_ids: [], 
                    company_subject_ids: [])
    end

end
