class Tutor::SurveysController < ApplicationController
  #before_action :init_courses
  
  #respond_to :html, :json
  
  def index
  end
  
  def new
  end
  
  def edit
  end
  
  def show
  end  
  
  def create
    @course = current_user.courses.new(course_params)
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
      
  private 
  
  def survey_params
    #params.require(:course_entity).permit(:title, :course_category_id)
  end
  
  #def init_courses
  #  @courses = current_user.courses.includes(:category)
  #end

end  