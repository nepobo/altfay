class User::Group < ApplicationRecord
  self.table_name = "user_groups"
  
  belongs_to :owner, class_name: "User", foreign_key: :user_id
  has_many :members, class_name: "User::Group::Member"
  has_many :contents, class_name: "User::Group::Content"
  has_many :documents, through: :contents, source: :contentable,
           :source_type => 'User::Document'
  has_many :videos, through: :contents, source: :contentable,
           :source_type => 'User::Video'
  has_many :video_categories, through: :contents, source: :contentable,
           :source_type => 'User::VideoCategory'         

  validates :name, presence: true
  
  scope :ordered, -> { order(:created_at) }
  scope :find_by_name, -> (name) { where("name ILIKE ?", "%#{name}%") }
  
  def applicants
    return [] unless owner.tutor?
    owner.pupils.where.not(id: members.pluck(:user_id)).ordered
  end
  
  def not_added_owner_documents
    return [] unless owner.tutor?
    owner.documents.where.not(id: documents.pluck(:id)).ordered
  end
  
  def not_added_owner_videos
    return [] unless owner.tutor?
    owner.videos.where.not(id: videos.pluck(:id)).ordered
  end
  
  def add_members(user_ids)
    existing_user_ids = members.pluck(:user_id)
    user_ids.each do |user_id|
      members.create(user_id: user_id) unless existing_user_ids.include?(user_id)
    end  
  end
  
  def add_documents(document_ids)
    existing_document_ids = documents.pluck(:id)
    document_ids.each do |document_id|
      next if existing_document_ids.include?(document_id)
      contents.create(contentable_id: document_id, 
                      contentable_type: "User::Document")
    end  
  end
  
  def delete_documents(document_ids)
    contents.where("contentable_id IN (?) AND 
                    contentable_type = 'User::Document'", 
                    document_ids).destroy_all
  end
  
  def add_videos(video_ids)
    existing_video_ids = videos.pluck(:id)
    video_ids.each do |video_id|
      next if existing_video_ids.include?(video_id)
      contents.create(contentable_id: video_id, 
                      contentable_type: "User::Video")
    end  
  end
  
  def delete_videos(video_ids)
    contents.where("contentable_id IN (?) AND 
                    contentable_type = 'User::Video'", 
                    video_ids).destroy_all
  end
  
  def to_param
    self.id
  end  
end  
