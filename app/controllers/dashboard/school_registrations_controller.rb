class Dashboard::SchoolRegistrationsController < DashboardController
  before_action :init_school
  before_action :ensure_unauthenticated
  skip_before_action :ensure_user_logged_in
  
  layout "login"
  
  def new
    @registration = SchoolRegistration.new
  end
  
  def create
    @registration = SchoolRegistration.new(registration_params)
	  if @registration.register
       login(@registration.user)
    else 
       render :new 
    end    
  end
  
  private

  def init_school
    @school = Company.find_by_id params[:school_id]
  end  

  def ensure_unauthenticated
    redirect_to(dashboard_contacts_path) && return if current_user
  end

  def registration_params
    params.require(:school_registration).permit(:first_name, :last_name, :email, 
                                         :phone, :password, :password_confirmation,
                                         :accepted_terms, :time_zone, :tutor_id,
                                         :language, :company_id, :company_group_id,
                                         :company_subject_ids, :company_role)
  end
end
   