class Pupil::CoursesController < ApplicationController
  before_action :init_courses
  
  def index
    @search = params[:search]
    @courses = @courses.with_title(@search) if @search
    @courses = @courses.ordered
  end
    
  def show
    course = @courses.find_by_slug params[:id]
    lection = course.sections.ordered.first.lections.ordered.first
    redirect_to pupil_course_lection_path(course, lection)
  end
  
  def lecture
    @course = @courses.find_by_slug params[:course_slug]
    @lection = @course.lections.find params[:lection_id]
    @trackings = @course.lection_trackings.for_user(current_user)
    render layout: 'course'
  end
  
  private

  def init_courses
    @courses = current_user.licensed_courses.distinct
  end 
   
end  