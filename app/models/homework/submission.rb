class Homework::Submission < ApplicationRecord
  belongs_to :homework
  belongs_to :user
  
  has_many :submission_attachments, 
      class_name: 'Homework::SubmissionAttachment',
      foreign_key: :submission_id,  
      dependent: :destroy
  
  has_many :folders, class_name: 'Storage::Folder', 
                     as: :belongable,
                     dependent: :destroy     
  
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
  
  def self.empty
    includes(:submission_attachments)
    .where(homework_submission_attachments: { submission_id: nil },
           description: nil,
           attachments: nil) 
  end
  
  def self.not_empty
    where.not(id: empty.ids)
  end  
  
  def add_files(file_ids)
    return unless file_ids.any?
    files = homework.user.files.where(id: file_ids)
    files.each do |file|
      file_attachments.create(attachable_id: file.id, 
                              attachable_type: 'Storage::File')
    end
  end
  
  def reject!
    rejected! && update_attributes(rejected_at: Time.zone.now)
  end
  
  def accept!
    accepted! && update_attributes(accepted_at: Time.zone.now)
  end    
    
  def self.prune_empty_records
    empty.destroy_all
  end  
end  