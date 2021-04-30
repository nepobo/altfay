json.extract! answer, :id, :data

json.question do  
  json.partial! 'api/v1/surveys/questions/question', question: answer.question
end  