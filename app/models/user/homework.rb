class User::Homework < ApplicationRecord
  self.table_name = "user_homeworks"
  
  belongs_to :user
  belongs_to :subject,
             class_name: 'Company::Subject',
             foreign_key: :subject_id,
             required: false
    
  #has_one :current_submission, -> { order('id DESC').limit(1) }, 
  #                            class_name: 'User::Homework::Submission',
  #                            foreign_key: :homework_id
    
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
  scope :ordered, -> { order(created_at: :desc) }
  scope :for_subject, -> (subject) { where(subject_id: subject.id) }
    
  def self.assigned_to(pupil)
    return none unless pupil
    joins(:homework_groups)
    .where(user_homework_groups: { group_id: pupil.tutor_groups.ids })
  end  
      
  def add_files(file_ids)
    return unless file_ids.any?
    files = user.files.where(id: file_ids)
    files.each do |file|
      attachments.create(attachable_id: file.id, 
                         attachable_type: "User::File")
    end                     
  end
  
  def status_for(user)
    last_submission = submissions.where(user_id: user.id)
                                 .not_empty
                                 .ordered
                                 .first 
    return "new" if last_submission.blank?
    return "accepted" if last_submission.accepted?
    return "processing" if last_submission.active?
    "rejected"
  end
  
  def users_with_submissions(group)
    group.users
         .joins(:homework_submissions)
         .includes(:homework_submissions)
         .where(user_homework_submissions: {homework_id: self.id})
         .merge(User::Homework::Submission.not_empty)
  end  
  
  def users_with_submission_status(group, status)
    return users_with_submissions(group) unless ['active', 
                                                 'accepted', 
                                                 'rejected'].include?(status)
    users_with_submissions(group).select do |user| 
      user.homework_submissions
          .not_empty
          .where(homework: self)
          .ordered
          .first&.status == status
    end 
  end
   
  def self.active_for(user)
    select do |hw| 
      !['accepted', 'processing'].include?(hw.status_for(user)) 
    end 
  end
  
  def self.accepted_for(user)
    select do |hw| 
      hw.status_for(user) == 'accepted' 
    end 
  end
  
  def self.processing_for(user)
    select do |hw| 
      hw.status_for(user) == 'processing' 
    end 
  end
  
  def copy_to(dest_groups)
    return false if dest_groups.blank?
    dest_groups.each do |group|
      groups << group
    end
  end       
end  