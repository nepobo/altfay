#class User::FolderFile < ApplicationRecord
#  self.table_name = "user_folder_files"
#  
#  belongs_to :file, class_name: "User::File", foreign_key: :file_id
#  belongs_to :folder, class_name: "User::FileFolder", 
#                      foreign_key: :folder_id
#  
#end  