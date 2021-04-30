class Api::V1::SurveysController < DashboardApiController
  respond_to :json

  before_action :init_survey, except: [:index, :show]
  
  def index
    @surveys = current_user.surveys.ordered
  end  
  
  def show
    @survey = Survey::Entity.find params[:id]
    render partial: 'survey', locals: { survey: @survey }
  end
  
  def update    
    if @survey.update(survey_params)      
      render partial: 'survey', locals: { survey: @survey }
    else
      render json: @survey.errors, status: :unprocessable_entity 
    end
  end
  
  def destroy
    @survey.destroy
    render json: { success: true }
  end     

  private
  
  def init_survey
    @survey= current_user.surveys.find params[:id]
  end  
  
  def survey_params
    params.require(:survey).permit(:name)
  end
  
end  