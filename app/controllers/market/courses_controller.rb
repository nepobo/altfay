class Market::CoursesController < ApplicationController
  skip_before_action :ensure_user_logged_in
  skip_before_action :ensure_user_activated?
  before_action :init_courses, only: :index
  before_action :init_categories

  def index
    @search = params[:search]
    @courses = @courses.with_title(@search).ordered if @search
  end
  
  def category
    @category = Course::Category.find_by_slug params[:category_id]
    @courses = @category.courses.for_sale.ordered
  end  
  
  def show
    @category = Course::Category.find_by_slug params[:category_id]
    @course = @category.courses.for_sale.find_by_slug params[:id]
  end
  
  private 
  
  def init_courses
    @courses = Course::Entity.for_sale
  end
  
  def init_categories
    @categories = Course::Category
                  .joins(:courses)
                  .where(course_entities: { status: Course::Entity.statuses[:for_sale] })
                  .distinct
                  .ordered
  end  
        
end