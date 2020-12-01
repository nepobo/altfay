class User::Homework < ApplicationRecord
  self.table_name = "user_homeworks"
  
  belongs_to :user
    
  has_many :homework_groups, dependent: :destroy
  has_many :groups, through: :homework_groups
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
    pupil_submissions = submissions.where(user_id: pupil.id)
    return "new" if pupil_submissions.blank?
    return "accepted" if pupil_submissions.with_status("accepted").any?
    return "processing" if pupil_submissions.last.active?
    "rejected"
  end   
end  