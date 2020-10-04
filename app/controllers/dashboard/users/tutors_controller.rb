class Dashboard::Users::TutorsController < DashboardController
  skip_before_action :ensure_user_logged_in, only: :subscribe
  skip_before_action :check_subdomain, only: :subscribe
  skip_before_action :verify_authenticity_token, only: :subscribe
  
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
  
end
