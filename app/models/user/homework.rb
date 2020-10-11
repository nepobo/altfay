class User::Homework < ApplicationRecord
  self.table_name = "user_homeworks"
  
  belongs_to :user
  has_many :homework_groups
  has_many :groups, through: :homework_groups
  has_many :attachments
  has_many :submissions
  
  validates :title, presence: true
  
  scope :with_title, -> (title) { where("title ILIKE ?", "%#{title}%") }
  scope :for_group, -> (group_id) { joins(:homework_groups)
                                    .where(user_homework_groups: {group_id: group_id} )
                                  }
  scope :ordered, -> { order(created_at: :desc) } 
  
  def self.assigned_to(pupil)
    return none unless pupil
    joins(:homework_groups)
    .where(user_homework_groups: { group_id: pupil.tutor_groups.ids })
    .ordered
  end  
  
  def add_document_attachments(document_ids)
    document_ids.each do |doc_id|
      attachments.create(attachable_id: doc_id, 
                         attachable_type: "User::Document")
    end                     
  end
  
  def add_video_attachments(video_ids)
    video_ids.each do |video_id|
      attachments.create(attachable_id: video_id, 
                         attachable_type: "User::Video")
    end                     
  end  
end  