class Tutor::Courses::SurveysController < ApplicationController
  before_action :init_course
  before_action :init_surveys
  
  respond_to :html, :json
  
  def index
  end
  
  def new
    @survey = @course.surveys.new
    @lection = @course.lections.find params[:lection_id]
    respond_modal_with @survey
  end
  
  def edit
  end
  
  def show
    @survey = @surveys.find_by_id params[:id]
  end  
  
  def create
    @survey = current_user.surveys
                          .new(survey_params.merge(course_id: @course.id))
    @lection = @course.lections.find params[:lection_id]                      
    #authorize @survey, :create?

    if @survey.save && 
       @lection &&
       @lection.update_attributes(content_id: @survey.id, 
                                  content_type: @survey.class.name)
      flash[:success] = t('.success')
      location = tutor_course_survey_path(@course.id, @survey)
    else
      flash.now[:alert] = t('.error')
      location = tutor_course_curriculum_path(@course.id)
    end
    respond_modal_with @survey, location: location
  end
  
  def report
    @survey = @surveys.find_by_id params[:id]
  end
  
  def export_answers
    @survey = @surveys.find_by_id params[:id]
    @user_answers = @survey.answers.group_by(&:user)
    @questions = @survey.questions.ordered
    respond_to do |format|
      format.xlsx {
        response.headers[
          'Content-Disposition'
        ] = "attachment; filename=#{@survey.name}.xlsx"
      }
      format.html { redirect_to tutor_course_survey_path(@course.id, survey) }
    end
  end  
      
  private
  
  def survey_params
    params.require(:survey_entity).permit(:name)
  end
  
  def init_course
    @course = current_user.courses.find params[:course_id]
  end  
  
  def init_surveys
    @surveys = @course.surveys
  end

end  