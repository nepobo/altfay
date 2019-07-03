class Dashboard::WorkspaceUserRegistrationsController < DashboardController
  before_action :ensure_unauthenticated, only: [:new, :create]
  
  def new
    @user = User.find_by!(uid: params[:user_uid])
    @registration = WorkspaceUserRegistration.new
  end
  
  def create
    @registration = WorkspaceUserRegistration.new(registration_params)
	  if @registration.register
       login(@registration.user)
    else 
       render :new 
    end    
  end

  private

  def ensure_unauthenticated
    redirect_to dashboard_root_url if current_user
  end

  def registration_params
    params.require(:workspace_user_registration).permit(:first_name, :last_name, :phone, :main_tutor_id)
  end
end
  
