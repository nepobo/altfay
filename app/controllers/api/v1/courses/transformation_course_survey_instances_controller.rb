class Api::V1::Courses::TransformationCourseSurveyInstancesController < DashboardApiController
  respond_to :json

  before_action :find_course
  
  def index
  end
  
  def create
    survey = Course::Transformation::Survey.first
    
    @survey_instance = Course::Transformation::SurveyInstance
                       .new(survey_instance_params
                            .merge({ user_id: current_user.id, 
                                     survey_id: survey.id })
                           )
                          
    if @survey_instance.save      
      render partial: 'survey_instance', locals: { survey_instance: @survey_instance }
    else
      render json: @survey_instance.errors, status: :unprocessable_entity 
    end                      
  end  

  private
  
  def find_course
    @course = Course::Entity.find params[:course_id]
  end
  
  def survey_instance_params
    params.require(:survey_instance)
          .permit(:email, :full_name, :birthdate, :birthtime, :city, :mother_name,
                  :mother_birthdate, :father_name, :father_birthdate)
  end
  
end