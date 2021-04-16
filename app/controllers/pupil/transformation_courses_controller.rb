class Pupil::TransformationCoursesController < ApplicationController
  before_action :init_course_license
    
  def show
    if @license.course_transformation_survey.present? &&
       @license.course_transformation_book.blank?
      redirect_to survey_form_pupil_transformation_course_path(@course) 
      return
    end
    
    if @license.course_transformation_book.present?
      redirect_to book_pupil_transformation_course_path(@course) 
      return
    end          
    
    redirect_to intro_pupil_transformation_course_path(@course)
  end
  
  def intro
    @intro_lection = @course.lections.ordered.first
  end  
  
  def survey_form
    @survey = if @license.course_transformation_survey.present?
      @license.course_transformation_survey
    else
      @license.build_course_transformation_survey
    end    
  end
  
  def submit_survey
    @survey = @license.build_course_transformation_survey(survey_params)
                          
    if @survey.save
      flash[:success] = t('.success')
      redirect_to book_pupil_transformation_course_path(@course)
    else
      flash.now[:alert] = t('.errors')
      render :survey_form
    end 
  end  
  
  def book
    unless @license.course_transformation_survey.present?
      redirect_to survey_form_pupil_transformation_course_path(@course)
      return
    end  
    
    @book = Course::Transformation::Book.find_or_create_by(license_id: @license.id)
    unless @book.ready? || @book.generating?
      @book.generating!
      Media::GenerateTransformationCourseBook.new(@book).perform
    end  
  end
  
  def tasks
    unless @license.course_transformation_survey.present?
      redirect_to survey_form_pupil_transformation_course_path(@course)
      return
    end
    
    unless @license.course_transformation_book.present?
      redirect_to book_pupil_transformation_course_path(@course)
      return
    end
  end      
  
  private
  
  def init_course_license
    @course = current_user.licensed_courses.find_by_slug params[:id]
    
    unless @course
      redirect_to pupil_courses_path, alert: t('.unable_find_course')
      return
    end  
    
    @license = @course.licenses.where(user_id: current_user.id).first
  end
  
  def survey_params
    params.require(:survey)
          .permit(:email, :full_name, :birthdate, :birthtime, :city, 
                  :mother_name, :mother_birthdate, :father_name, 
                  :father_birthdate, :time_per_day)
  end 
   
end  