class User::Document < ApplicationRecord
  self.table_name = "user_documents"
  
  belongs_to :owner, class_name: 'User', foreign_key: :user_id
  has_many :group_contents, as: :contentable
  has_many :groups, through: :group_contents
  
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
  
  scope :free, -> { where(access_level: 0) }
  scope :ordered, -> { order(:title) }   
  
  def self.accessible_for(user)
    return none unless user.tutor_subscriptions.any?
    
    document_ids = User::Group::Content.where(group_id: user.tutor_groups.pluck(:id),
                                              contentable_type: "User::Document")
                                       .pluck(:contentable_id)
    
    free_documents_sql = user.tutor_subscriptions.map do |subscription|
      "(user_documents.user_id = #{subscription.tutor_id} AND is_free IS TRUE)"
    end.join(' OR ')                                   
                                                                              
    where(id: document_ids).or(where(free_documents_sql)).ordered
  end  
  
  def to_param
    id
  end                                                 
end
