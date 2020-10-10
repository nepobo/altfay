class User::Homework::Submission < ApplicationRecord
  belongs_to :homework
  belongs_to :user
  
  mount_uploaders :attachments, HomeworkSubmissionAttachmentUploader 
  
  enum status: {
    active: 0,
    accepted: 1,
    rejected: 2
  }
  
  scope :sent_by_user, -> (user_id) { where(user_id: user_id) }
  scope :ordered, -> { order(created_at: :desc) }
  
  def self.with_status(status_code)
    return none unless statuses.keys.include?(status_code)
    where(status: status_code)
  end  
end  