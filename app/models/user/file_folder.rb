class User::FileFolder < ApplicationRecord
  self.table_name = "user_folders"
  
  has_ancestry
  
  belongs_to :owner, class_name: "User", 
                     foreign_key: :user_id
  has_many :folder_files, class_name: "User::FolderFile", 
                          foreign_key: :folder_id, 
                          dependent: :destroy
  has_many :files, through: :folder_files
  has_many :group_contents, as: :contentable, 
                            class_name: "User::Group::Content",
                            dependent: :destroy
  has_many :groups, through: :group_contents 
  
  validates :name, presence: true
  
  scope :ordered, -> { order(:position, :name) }
  scope :ordered_by_name, -> { order(:name) }
  
  def self.with_name(folder_name)
    return none unless folder_name
    where("name ILIKE ?", "%#{folder_name}%")
  end
  
  def self.accessible_for(user, tutor_id=nil)
    groups_list = if tutor_id.present? 
      user.tutor_groups.where(user_id: tutor_id)
    else 
      user.tutor_groups
    end  
    folders = User::Group::Content.
                          joins(:group).
                          where(contentable_type: "User::FileFolder",
                                user_groups: {id: groups_list.pluck(:id)}
                               ).
                          map(&:contentable).compact                          
    folder_ids = folders.map(&:id)
    folders.map { |folder| folder_ids << folder.descendant_ids }
    where(id: folder_ids.flatten.uniq)                      
  end
  
  def full_name
    return self.name unless ancestors?
    [ancestors.pluck(:name).flatten, self.name].join("/") 
  end  
end    
