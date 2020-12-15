class User::Homework < ApplicationRecord
  self.table_name = "user_homeworks"
  
  belongs_to :user
  belongs_to :subject,
             class_name: 'Company::Subject',
             foreign_key: :subject_id,
             required: false
    
  has_many :homework_groups, dependent: :destroy
  has_many :groups, through: :homework_groups
  has_many :users, through: :groups
  has_many :attachments, dependent: :destroy
  has_many :submissions, dependent: :destroy
  has_many :folders, as: :belongable,
                     class_name: "User::FileFolder",
                     dependent: :destroy 
  
  validates :title, presence: true
  #validates :groups, presence: true
  
  scope :with_title, -> (title) { where("title ILIKE ?", "%#{title}%") }
  scope :for_group, -> (group_id) { joins(:homework_groups)
                                    .where(user_homework_groups: {group_id: group_id})
                                  }
  scope :accepted, -> { left_joins(:submissions)
                        .where(user_homework_submissions: { status: User::Homework::Submission.statuses[:accepted] }) }
  scope :not_accepted, -> { where.not(id: accepted) }                                
  scope :ordered, -> { order(created_at: :desc) } 
  scope :ordered_by_status, -> { order("user_homework_submissions.status") }
  scope :for_subject, -> (subject) { where(subject_id: subject.id) }
  
  def self.assigned_to(pupil, accepted=false)
    return none unless pupil
    joins(:homework_groups)
    .where(user_homework_groups: { group_id: pupil.tutor_groups.ids })
  end  
  
  def self.accepted_for_pupil(pupil:)
    return none unless pupil 
    left_joins(:submissions)
    .where("user_homework_submissions.status = ? AND 
            user_homework_submissions.user_id = ?",
           User::Homework::Submission.statuses[:accepted], pupil.id) 
  end
  
  def self.not_accepted_for_pupil(pupil:)
    return none unless pupil
    where.not(id: accepted_for_pupil(pupil: pupil))
  end   
  
  def add_files(file_ids)
    return unless file_ids.any?
    files = user.files.where(id: file_ids)
    files.each do |file|
      attachments.create(attachable_id: file.id, 
                         attachable_type: "User::File")
    end                     
  end
  
  def status_for(pupil)
    last_submission = submissions.where(user_id: pupil.id)
                                 .not_empty
                                 .ordered
                                 .first 
    return "new" if last_submission.blank?
    return "accepted" if last_submission.accepted?
    return "processing" if last_submission.active?
    "rejected"
  end
  
  def users_with_submissions
    users.joins(:homework_submissions)
         .includes(:homework_submissions)
         .where(user_homework_submissions: {homework_id: self.id})
         .merge(User::Homework::Submission.not_empty)
  end  
  
  def users_with_submission_status(status)
    return users_with_submissions unless ['active', 
                                          'accepted', 
                                          'rejected'].include?(status)
    users_with_submissions.select do |user| 
      user.homework_submissions
          .not_empty
          .where(homework: self)
          .ordered
          .first&.status == status
    end 
  end      
end  