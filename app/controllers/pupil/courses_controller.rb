class Pupil::CoursesController < ApplicationController
  
  layout 'application_nosidebar'

  def index
    base_scope = Course::Entity.for_sale.ordered
    @search = params[:search]
    base_scope = base_scope.with_title(@search) if @search
    @courses = base_scope.ordered
  end
    
  def show
    course = Course::Entity.for_sale.ordered.find_by_slug params[:id]
    lection = course.sections.ordered.first.lections.ordered.first
    redirect_to pupil_course_lection_path(course, lection)
  end
  
  def lecture
    @course = Course::Entity.for_sale.ordered.find_by_slug params[:course_slug]
    @lection = @course.lections.find params[:lection_id]
  end   
   
end  