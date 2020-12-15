namespace :homework_submissions do
  desc "Delete empty homework submissions"
  task delete_empty_submissions: :environment do
    Homework::Submission.includes(:submission_attachments, :attachments)
                        .where(user_homework_submission_attachments: { submission_id: nil },
                               description: nil,
                               attachments: nil)  
  end
end 