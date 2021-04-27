class Tutor::SurveysController < ApplicationController
  before_action :init_surveys
  
  respond_to :html, :json
  
  def index
    @search = params[:search]
    @surveys = @surveys.with_name(@search) if @search
    @surveys = @surveys.ordered
  end
  
  def new
    @survey = current_user.surveys.new
    respond_modal_with @survey
  end
  
  def edit
  end
  
  def show
    @survey = @surveys.find_by_id params[:id]
  end  
  
  def create
    @survey = current_user.surveys.new(survey_params)
    #authorize @survey, :create?

    if @survey.save
      flash[:success] = t('.success')
      location = tutor_survey_path(@survey.id)
    else
      flash.now[:alert] = t('.error')
      location = tutor_surveys_path
    end
    respond_modal_with @survey, location: location
  end
      
  private 
  
  def survey_params
    params.require(:survey_entity).permit(:name)
  end
  
  def init_surveys
    @surveys = current_user.surveys
  end

end  