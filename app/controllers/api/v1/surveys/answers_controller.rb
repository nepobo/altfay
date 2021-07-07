class Api::V1::Surveys::AnswersController < DashboardApiController
  respond_to :json

  before_action :find_survey

  def index
    @answers = @survey.answers.kept.group_by(&:license)
    @questions = @survey.questions.ordered
  end

  def user_answers
    license = current_user.course_licenses
                          .kept
                          .find params[:license_id]
    @answers = license.present? ?
               @survey.answers.for_license(license) :
               Survey::Answer.none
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