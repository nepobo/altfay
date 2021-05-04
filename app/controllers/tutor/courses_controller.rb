class Tutor::CoursesController < ApplicationController
  before_action :init_courses
  
  respond_to :html, :json
  
  def index
    @search = params[:search]
    @courses = @courses.with_title(@search) if @search
    @courses = @courses.ordered
  end
  
  def new
    @course = current_user.courses.new
    respond_modal_with @course
  end
  
  def edit
  end
  
  def show
    @course = @courses.find_by_id params[:id]
  end  
  
  def create
    @course = current_user
              .courses
              .new(course_params.merge(type: Course::GeneralCourse.name))
    #authorize @meeting, :create?

    if @course.save
      flash[:success] = t('.success')
      location = tutor_course_path(@course.id)
    else
      flash.now[:alert] = t('.error')
      location = tutor_courses_path
    end
    respond_modal_with @course, location: location
  end
  
  def details
  end
  
  def curriculum
  end
  
  def price
  end
  
  def publication
  end
  
  def users
  end  
  
  def preview    
    course = @courses.find_by_slug params[:id]
    lection = course.lections.ordered.first
    redirect_to tutor_course_lection_path(course, lection)
  end
  
  def lecture
    @course = @courses.find_by_slug params[:course_slug]
    @lection = @course.lections.find params[:lection_id]
    @trackers = Course::LectionTracker.none
    render layout: 'course'
  end
  
  def export_users
    @course = @courses.find_by_id params[:id]
    @licenses = @course.licenses
    respond_to do |format|
      format.xlsx {
        response.headers[
          'Content-Disposition'
        ] = "attachment; filename=#{@course.title}.xlsx"
      }
      format.html { redirect_to tutor_course_users_path(@course.id) }
    end
  end     
      
  private 
  
  def course_params
    params.require(:course_entity).permit(:title, :course_category_id)
  end
  
  def init_courses
    @courses = current_user.courses.includes(:category)
  end

end  