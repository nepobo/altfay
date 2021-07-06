class Api::V1::Surveys::AnswersController < DashboardApiController
  respond_to :json

  before_action :find_survey

  def index
    @answers = @survey.answers.group_by(&:user)
    @questions = @survey.questions.ordered
  end

  def user_answers
    @answers = @survey.answers.by_user(current_user)
  end

  def create
    creator = SurveyManager::AnswersCreator.new(current_user,
                                                @survey,
                                                params[:license_id],
                                                answers_params)

    render json: {success: creator.perform}
  end

  private

  def find_survey
    @survey = Survey::Entity.find params[:survey_id]
  end

  def answers_params
    params.require(:answers).permit!
  end

end