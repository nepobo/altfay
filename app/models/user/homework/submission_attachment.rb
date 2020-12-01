class User::Homework::SubmissionAttachment < ApplicationRecord
  belongs_to :submission
  belongs_to :attachable, polymorphic: true
  
  scope :not_deleted, -> { where.not(attachable_id: nil) }
end  