class Dashboard::Users::TutorsController < DashboardController
  skip_before_action :ensure_user_logged_in, only: :subscribe
  skip_before_action :check_subdomain, only: :subscribe
  skip_before_action :verify_authenticity_token, only: :subscribe
  
  respond_to :html, :json
  
  def index
    @tutors = User.with_role(:tutor)
                  .with_published_page_for_locale(I18n.locale)
                  .exclude_user(current_user)
                  .ordered
    respond_modal_with @tutors
  end
  
  def search
    base_scope = User.with_role(:tutor)
                     .with_published_page_for_locale(I18n.locale)
                     .exclude_user(current_user)
    @search = params[:search]
    base_scope = base_scope.with_name_or_occupation(@search).ordered if @search
    @tutors = base_scope
  end  
  
  def subscribe
    return unless current_user
    tutor = User.find_by_id params[:id]
    @subscription = tutor.add_subscriber(current_user)
    respond_to do |format|
      format.html do
        if @subscription 
          flash[:success] = t("frontend.personal_page.subscription.success_modal_title")
          redirect_to dashboard_contact_path(tutor)
        else
          redirect_back(fallback_location: dashboard_contacts_path)
        end    
      end  
      format.js
    end  
  end
  
end
