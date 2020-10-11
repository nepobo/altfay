module SubmissionsHelper 
  
  def submission_card_border_class(submission)
    return "" if submission.active?
    return "border-success" if submission.accepted?
    "border-danger"
  end
  
  def submission_status_class(submission)
    return "badge-primary" if submission.active?
    return "badge-success" if submission.accepted?
    "badge-danger"
  end  
  
end