class User::File < ApplicationRecord
  self.table_name = "user_files"
  
  belongs_to :owner, class_name: "User", foreign_key: :user_id
  belongs_to :content, polymorphic: true
  has_many :folder_files, class_name: "User::FolderFile", 
                          foreign_key: :file_id, 
                          dependent: :destroy
  has_many :folders, through: :folder_files
  has_many :group_contents, as: :contentable, 
                            class_name: "User::Group::Content"
  has_many :groups, through: :group_contents
  
  scope :ordered, -> { order(:position) }
  
  def self.roots
    left_joins(:folder_files).where(user_folder_files: {id: nil})
  end  
  
  def video?
    self.content_type == "User::Video"
  end
  
  def document?
    self.content_type == "User::Document"
  end    
  
end  