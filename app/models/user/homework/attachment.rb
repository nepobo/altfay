class User::Homework::Attachment < ApplicationRecord
  belongs_to :homework
  belongs_to :attachable, polymorphic: true
  
  scope :not_deleted, -> { where.not(attachable_id: nil) }
end  