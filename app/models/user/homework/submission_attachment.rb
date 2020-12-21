class User::Homework::SubmissionAttachment < ApplicationRecord
  belongs_to :submission
  belongs_to :attachable, polymorphic: true
  
  scope :not_deleted, -> { where.not(attachable_id: nil) }
  
  def image?
    attachable&.image?
  end
  
  def video?
    attachable&.video?
  end
end  