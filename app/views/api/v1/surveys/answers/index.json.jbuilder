json.answers @answers do |user, answers|
  json.user_name user.full_name
  
  @questions.each do |question|
    answer = answers.find { |a| a.question_id == question.id }
    answer_data = answer.present? ? answer.data : ''
    json.set! "q#{question.id}", answer_data
  end    
end

json.questions @questions do |question|
  json.id question.id
  json.name question.name   
end 