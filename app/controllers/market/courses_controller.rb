class Market::CoursesController < ApplicationController
  skip_before_action :ensure_user_logged_in 
  before_action :init_courses, only: :index
  
  layout 'application_fullwidth'

  def index
    @categories = Course::Category.joins(:courses).ordered
  end
  
  def show
    @course = @courses.find_by_id params[:id]
  end
  
  def search
    base_scope = Course::Entity.for_sale
    @search = params[:search]
    base_scope = base_scope.with_title(@search).ordered if @search
    @courses = base_scope
  end 
  
  private 
  
  def init_courses
    @courses = Course::Entity.for_sale
  end  
        
end