class User::VideoCategory < ApplicationRecord
  self.table_name = "user_video_categories"
  
  has_ancestry
  
  belongs_to :owner, class_name: User, foreign_key: :user_id
  has_many :videos, class_name: User::Video, dependent: :nullify
  has_many :group_contents, as: :contentable, class_name: "User::Group::Content"
  has_many :groups, through: :group_contents 
  
  validates :title, presence: true
  
  scope :ordered, -> { order(:title) }
  
  def self.accessible_for(user, tutor_id)
    cat_ids = User::Group::Content.
                          joins(:group).
                          where(contentable_type: "User::VideoCategory",
                                user_groups: {user_id: tutor_id}
                               ).
                          pluck(:contentable_id)
    where(id: cat_ids).ordered                      
  end
  
  def to_param
    id
  end
  
  def full_title
    return self.title unless ancestors?
    [ancestors.pluck(:title).flatten, self.title].join("/") 
  end  
end    
