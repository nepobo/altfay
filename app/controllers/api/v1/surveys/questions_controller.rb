class Api::V1::Surveys::QuestionsController < DashboardApiController
  respond_to :json

  before_action :find_survey
  
  def index
    @questions = @survey.questions.ordered
  end  
  
  def create
    @question = @survey.questions.new(question_params)
    
    if @question.save
      render partial: 'question', locals: { question: @question }
    else
      render json: @question.errors, status: :unprocessable_entity 
    end
  end  

  def update
    @question = @survey.questions.find params[:id]
    
    if @question.update_attributes(question_params)
      render partial: 'question', locals: { question: @question }
    else
      render json: @question.errors, status: :unprocessable_entity 
    end
  end 
  
  def destroy
    question = @survey.questions.find params[:id]
    question.destroy
    render json: { success: true }
  end
  
  def sort 
    params[:questions].each_with_index do |id, index|
      question = @survey.questions.find_by_id id
      question.update_attributes(position: index + 1) if question
    end
    render json: { success: true }
  end      

  private
  
  def find_survey
    @survey = current_user.surveys.find params[:survey_id]
  end  
  
  def question_params
    params.require(:question).permit(:name, :qtype, :required, options: [])
  end
  
end 