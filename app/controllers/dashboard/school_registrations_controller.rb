class Dashboard::SchoolRegistrationsController < DashboardController
  before_action :init_school
  before_action :ensure_unauthenticated
  skip_before_action :ensure_user_logged_in
  
  layout "login"
  
  def new
    @registration = SchoolRegistration.new(company_role: 'pupil')
  end
  
  def create
    @registration = SchoolRegistration.new(registration_params)
    puts registration_params.inspect
    puts @registration.inspect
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
    params.require(:school_registration)
          .permit(:first_name, :last_name, :password, :password_confirmation,
                  :time_zone, :username, :language, :company_id, :company_group_id,
                  :company_role, :accepted_terms, company_subject_ids: [])
  end
end
   