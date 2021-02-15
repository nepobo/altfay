class Market::CoursesController < ApplicationController
  skip_before_action :ensure_user_logged_in 
  before_action :init_courses, only: :index
  before_action :init_categories
  
  layout 'application_fullwidth'

  def index
  end
  
  def category
    @category = @categories.find_by_slug params[:category_id]
    @courses = @category.courses.for_sale.ordered
  end  
  
  def show
    @category = @categories.find_by_slug params[:category_id]
    @course = @category.courses.for_sale.find_by_slug params[:id]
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
  
  def init_categories
    @categories = Course::Category.joins(:courses).distinct.ordered
  end  
        
end