class User::FileFolder < ApplicationRecord
  self.table_name = 'user_folders'
  
  has_ancestry
  
  belongs_to :owner, class_name: 'User', 
                     foreign_key: :user_id
  belongs_to :conversation, class_name: 'Chat::Conversation',
                            foreign_key: :chat_conversation_id,
                            required: false
  belongs_to :belongable, polymorphic: true, required: false                          
                                                      
  has_many :files, class_name: 'User::File',
                   foreign_key: :folder_id,
                   dependent: :destroy
                     
  has_many :group_contents, as: :contentable, 
                            class_name: 'User::Group::Content',
                            dependent: :destroy
                            
  has_many :groups, through: :group_contents 
  
  before_destroy :destroy_descendants
  
  validates :name, presence: true
  
  scope :ordered, -> { order(:position, :name) }
  scope :ordered_by_name, -> { order(:name) }
  scope :exclude_folders, -> (ids) { where.not(id: ids) }
  scope :not_for_homeworks, -> { where(homeworks_folder: false) }
  
  def self.with_name(folder_name)
    return none unless folder_name
    where("name ILIKE ?", "%#{folder_name}%")
  end
  
  def self.accessible_for(user, tutor_id=nil, search=nil)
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
    base_scope = where(id: folder_ids.flatten.uniq)
    search.present? ? base_scope.with_name(search) : base_scope                     
  end
  
  def full_name
    return self.name unless ancestors?
    [ancestors.pluck(:name).flatten, self.name].join("/") 
  end
  
  def copy_to(f_ids)
    #return false unless f_ids
    #folders_to_copy = owner.file_folders.where(id: f_ids)
    #return false unless folders_to_copy.any?
    #self.folders << folders_to_copy
  end
  
  def move_to(folder_id:)
    return false unless folder_id
    self.parent_id = folder_id
    save
  end
  
  def share_with(g_ids)
    self.group_ids = g_ids
    save 
  end
  
  def total_files_size
    descendants.map { |d| d.files.count }.sum + files.count  
  end 
  
  def can_be_destroyed?
    all_folder_files = [files + descendants.map { |d| d.files }].flatten
    return true if all_folder_files.all? { |file| file.can_be_destroyed? }
    false
  end   
  
  private 
  
  def destroy_descendants
    descendants.destroy_all
  end  
end    
