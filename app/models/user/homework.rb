class User::Homework < ApplicationRecord
  self.table_name = "user_homeworks"
  
  belongs_to :user
  has_many :homework_groups
  has_many :groups, through: :homework_groups
  has_many :attachments
  has_many :submissions
  
  validates :title, presence: true
  #validates :groups, presence: true
  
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
  
  def add_files(file_ids)
    return unless file_ids.any?
    files = user.files.where(id: file_ids)
    files.each do |file|
      attachments.create(attachable_id: file.id, 
                         attachable_type: "User::File")
    end                     
  end 
end  