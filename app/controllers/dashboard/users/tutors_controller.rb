class Dashboard::Users::TutorsController < DashboardController
  skip_before_action :ensure_user_logged_in, only: :subscribe
  skip_before_action :check_subdomain, only: :subscribe
  skip_before_action :verify_authenticity_token, only: :subscribe
  before_action :find_subscription, only: :unsubscribe  
    
  def index
    authorize User::Tutor, :index?
    if params[:search] 
      @tutors = current_user.tutors
                            .ordered
                            .search_by_full_name(params[:search])
                            .page(params[:page])
                            .per(10)
      @invitations = Invitation.none                      
    else 
      @tutors = current_user.tutors
                            .ordered
                            .page(params[:page])
                            .per(10)
      @invitations = current_user.incoming_invitations.not_approved             
    end 
  end
  
  def unsubscribe
    if @subscription && @subscription.destroy
      flash[:success] = I18n.t("subscription.unsubscribe_success")
    else 
      flash[:alert] = I18n.t("subscription.unsubscribe_error")
    end
    redirect_to dashboard_tutors_path   
  end
  
  def subscribe
    return unless current_user
    tutor = User.find_by_id params[:id]
    @subscription = tutor.add_subscriber(current_user)
    respond_to do |format|
      format.html do
        flash[:success] = t("frontend.personal_page.subscription.success_modal_title")
        redirect_to refinery.root_url(subdomain: tutor.page.subdomain)
      end  
      format.js
    end  
  end
  
  private 
  
    def find_subscription
      @subscription = Subscription.where(tutor_id: params[:id],
                                         user_id: current_user.id).first
    end  
end
