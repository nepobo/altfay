class User::File < ApplicationRecord
  self.table_name = "user_files"
  
  JOIN_SQL = "LEFT OUTER JOIN user_videos ON user_videos.id = user_files.content_id
              AND user_files.content_type = 'User::Video'
              LEFT OUTER JOIN user_documents ON user_documents.id = user_files.content_id
              AND user_files.content_type = 'User::Document'"
  
  belongs_to :owner, class_name: "User", foreign_key: :user_id
  belongs_to :content, polymorphic: true
  has_many :folder_files, class_name: "User::FolderFile", 
                          foreign_key: :file_id, 
                          dependent: :destroy
  has_many :folders, through: :folder_files
  has_many :group_contents, as: :contentable, 
                            class_name: "User::Group::Content"
  has_many :groups, through: :group_contents
  
  before_destroy :destroy_file_content
  
  scope :ordered, -> { order(:position) }
  
  def self.with_title(title)
    return none unless title
    joins(JOIN_SQL)
    .where("user_videos.title ILIKE ? OR user_documents.title ILIKE ?",
          "%#{title}%", "%#{title}%")       
  end
  
  def self.with_file_url(url)
    return nil unless url
    joins(JOIN_SQL)
    .where("user_videos.file_url = ? OR user_documents.file_url = ?", url, url) 
  end
  
  def self.ordered_by_content
    joins(JOIN_SQL)
    .left_joins(:folder_files)
    .order("user_folder_files.folder_id, 
            user_files.position, 
            user_videos.title,
            user_documents.title")
  end   
    
  def self.roots
    left_joins(:folder_files).where(user_folder_files: {id: nil})
  end  
  
  def video?
    self.content_type == "User::Video"
  end
  
  def document?
    self.content_type == "User::Document"
  end
  
  def copy_to(f_ids)
    return false unless f_ids
    folders_to_copy = owner.file_folders.where(id: f_ids)
    return false unless folders_to_copy.any?
    self.folders << folders_to_copy
  end
  
  def move(from_folder:, to_folder:)
    return false unless to_folder
    self.folders.delete(owner.file_folders.find(from_folder)) if from_folder
    self.folders << owner.file_folders.find(to_folder)
  end
  
  def share_with(g_ids)
    return false unless g_ids
    share_with_groups = owner.groups
                             .where(id: g_ids)
                             .where.not(id: groups.ids)
    share_with_groups.each { |group| groups << group }  
  end 
  
  private 
  
  def destroy_file_content
    content.destroy
  end  
  
end  