module SurveyManager
  class AnswersCreator

    def initialize(user, survey, license_id, opts)
      @user = user
      @survey = survey
      @license_id = license_id
      @opts = opts
    end

    def perform
      return false if @license_id.blank?

      @opts.each do |key, answer|
        question_id = key.gsub('q', '')
        question = @survey.questions.where(id: question_id).first
        next unless question

        data = answer.is_a?(Array) ? answer.join(', ') : answer
        Survey::Answer.create(user_id: @user.id,
                              survey_id: @survey.id,
                              question_id: question.id,
                              license_id: @license_id,
                              data: data
                              )
      end
      true
    rescue => e
      logger.error e.message
      logger.error e.backtrace
      false
    end

  end
end