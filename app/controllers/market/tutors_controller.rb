class Market::TutorsController < ApplicationController
  skip_before_action :ensure_user_logged_in
  skip_before_action :check_subdomain, only: :subscribe
  skip_before_action :verify_authenticity_token, only: :subscribe
  
  respond_to :html, :json
  
  layout 'application_fullwidth'
  
  def index
    @tutors = User.with_role(:tutor)
                  .with_published_page_for_locale(I18n.locale)
                  .order(:created_at)
                  #.ordered
    @occupations = Occupation.includes(children: :users).ordered.root
  end
  
  def show
  end  
  
  def search
    base_scope = User.with_role(:tutor)
                     .with_published_page_for_locale(I18n.locale)
    @search = params[:search]
    base_scope = base_scope.with_name_or_occupation(@search)
                           .order(:created_at) if @search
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
          redirect_to tutor_contact_path(tutor)
        else
          redirect_back(fallback_location: tutor_contacts_path)
        end    
      end  
      format.js
    end  
  end
  
end
