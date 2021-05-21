class Market::TutorsController < ApplicationController
  skip_before_action :ensure_user_logged_in
  skip_before_action :ensure_user_activated?
  skip_before_action :check_subdomain, only: :subscribe
  
  respond_to :html, :json
  
  def index
    @search = params[:search]
    @tutors = User.with_role(:tutor)
                  .with_published_page_for_locale(I18n.locale)
                  .order(:created_at)
                  #.ordered
    @tutors = @tutors.with_name_or_occupation(@search) if @search
    @occupations = Occupation.includes(children: :users).ordered.root
  end
  
  def show
    @tutor = User.joins(:page)
                .where('personal_pages.subdomain = ?', params[:id])
                .first
    @page = @tutor&.page
    
    redirect_to(tutors_path) && return unless @tutor && @page           
  end  
  
  def subscribe
    tutor = User.find_by_id params[:id]
    
    unless current_user.present?
      flash[:notice] = t('.need_to_login')
      redirect_to(tutor_path(tutor.page.subdomain) && return)
    end
    
    @subscription = tutor.add_subscriber(current_user) if current_user
    if @subscription
      flash[:success] = t('.success')
    else
      flash[:alert] = t('.error')
    end    
    redirect_to tutor_path(tutor.page.subdomain)
  end
  
end
