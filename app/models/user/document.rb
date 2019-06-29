class User::Document < ApplicationRecord
  self.table_name = "user_documents"
  
  belongs_to :owner, class_name: 'User', foreign_key: :user_id
  
  validates :title, :access_level, presence: true
  validates :access_level, numericality: { only_integer: true }
  validates_inclusion_of :access_level, in: 0..10
  validates :description, length: { maximum: 500 }
                                           
  mount_uploader :attachment, UserDocumentsAttachmentUploader
  validates :attachment, 
         presence: true, 
         file_size: { 
            less_than_or_equal_to: 5.megabytes 
         }
  
  def to_param
    id
  end                                                 
end
