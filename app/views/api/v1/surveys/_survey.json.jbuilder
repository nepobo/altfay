json.extract! survey, :id, :name

json.questions survey.questions.ordered do |question|
  json.partial! 'api/v1/surveys/questions/question', question: question
end