class Pupil::CoursesController < ApplicationController
  before_action :init_courses, only: :index
  before_action :init_course_license, only: [:show, :lecture]
  
  def index
    @search = params[:search]
    @courses = @courses.with_title(@search) if @search
    @courses = @courses.ordered
  end
    
  def show
    @license.start unless @license.started?
    
    puts @license.errors.full_messages
    
    if @course.transformation?
      redirect_to pupil_transformation_course_path(@course)
      return
    end
    
    lection = @license.last_visited_lection
    redirect_to pupil_course_lection_path(@course, lection)
  end
  
  def lecture
    @lection = @course.lections.find params[:lection_id]
    @trackers = @license.lection_trackers
    render layout: 'course'
  end
  
  private

  def init_courses
    @courses = current_user.licensed_courses.distinct
  end
  
  def init_course_license
    @course = current_user.licensed_courses.find_by_slug params[:id]
    
    unless @course
      redirect_to pupil_courses_path, alert: t('.unable_find_course')
      return
    end  
    
    @license = @course.licenses.where(user_id: current_user.id).first
  end  
   
end  