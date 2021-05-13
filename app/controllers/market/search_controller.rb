class Market::SearchController < ApplicationController
  skip_before_action :ensure_user_logged_in
  skip_before_action :ensure_user_activated?

  def index
    @search = params[:search]
    
    courses = Course::Entity.for_sale
    courses = courses.with_title(@search).ordered if @search
    @courses = courses
    
    tutors = User.with_role(:tutor)
                 .with_published_page_for_locale(I18n.locale)
    tutors = tutors.with_name_or_occupation(@search)
                   .order(:created_at) if @search
    @tutors = tutors
    
    respond_to do |format|
      format.js
      format.html { redirect_to courses_path }
    end  
  end  
end  