class User::Homework::Attachment < ApplicationRecord
  belongs_to :homework
  belongs_to :attachable, polymorphic: true
  
  scope :not_deleted, -> { where.not(attachable_id: nil) }
  
  def video?
    self.attachable_type == "User::Video"
  end
  
  def document?
    self.attachable_type == "User::Document"
  end 
end  