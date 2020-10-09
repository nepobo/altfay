class User::Homework < ApplicationRecord
  self.table_name = "user_homeworks"
  
  belongs_to :user
  has_many :homework_groups
  has_many :groups, through: :homework_groups
  
  validates :title, presence: true
  
  scope :with_title, -> (title) { where("title ILIKE ?", "%#{title}%") }
  scope :for_group, -> (group_id) { joins(:homework_groups)
                                    .where(user_homework_groups: {group_id: group_id} )
                                  }
  scope :ordered, -> { order(created_at: :desc) }
end  