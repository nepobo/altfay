class Storage::File < ApplicationRecord
  include Discard::Model
  
  #default_scope -> { kept }
  
  JOIN_SQL = "LEFT OUTER JOIN storage_videos ON 
              storage_videos.id = storage_files.content_id
              AND storage_files.content_type = 'Storage::Video'
              LEFT OUTER JOIN storage_documents ON 
              storage_documents.id = storage_files.content_id
              AND storage_files.content_type = 'Storage::Document'"
  
  belongs_to :owner, class_name: 'User', 
                     foreign_key: :user_id
                     
  belongs_to :creator, class_name: 'User', 
                       foreign_key: :creator_id,
                       required: false
                                             
  belongs_to :content, polymorphic: true
  
  belongs_to :folder, class_name: 'Storage::Folder', required: false
                      
  has_many :group_contents, as: :contentable, 
                            class_name: 'Group::Content',
                            dependent: :destroy
                            
  has_many :groups, through: :group_contents
  
  has_many :chat_message_attachments, 
           as: :attachment,
           class_name: 'Chat::MessageAttachment',
           dependent: :nullify
  
  has_many :homework_attachments, 
           as: :attachable,
           class_name: 'Homework::Attachment',
           dependent: :destroy
           
  has_many :homework_submission_attachments, 
           as: :attachable,
           class_name: 'Homework::SubmissionAttachment',
           dependent: :destroy
           
  has_many :course_lections,
           as: :content,
           class_name: 'Course::Lection',
           dependent: :restrict_with_error
  
  has_many :courses,
           class_name: 'Course::Entity',
           foreign_key: :promo_video_id,
           dependent: :restrict_with_error         
           
  before_destroy :destroy_content
  
  validates :name, presence: true
    
  scope :ordered, -> { order(:position, :name) }
  
  scope :ordered_by_content, -> { order(:folder_id, :position, :name) }
  
  scope :roots, -> { where(folder_id: nil) }
  
  scope :videos, -> { where(content_type: 'Storage::Video') }  
  
  delegate :url, :image_url, :file_type, :duration, to: :content, allow_nil: true
  
  def self.with_name(name)
    return none unless name
    where("name ILIKE ?", "%#{name}%")       
  end
  
  def self.with_file_url(url)
    return nil unless url
    joins(JOIN_SQL)
    .where('storage_videos.file_url = ? OR storage_documents.file_url = ?', url, url) 
  end
        
  def video?
    self.content_type == 'Storage::Video'
  end
  
  def document?
    self.content_type == 'Storage::Document'
  end
  
  def image?
    document? && content.image?
  end
  
  def file_type_short
    return '' unless file_type
    matched_data = file_type.match(/\/[a-z]{1,5}$/)
    return '' unless matched_data
    matched_data[0].gsub('/', '')
  end  
  
  def copy_to(f_ids)
    return make_copy.save unless f_ids
    folders_to_copy = owner.folders.where(id: f_ids)
    folders_to_copy.each do |folder|
      new_file = make_copy
      new_file.folder_id = folder.id
      new_file.save
    end  
  end
  
  def move(from_folder:, to_folder:)
    return false unless to_folder
    self.folder_id = owner.folders.find(to_folder)&.id
    save
  end
   
  def share_with(g_ids)
    self.group_ids = g_ids
    save
  end
  
  def course_titles
    course_lections.map { |l| l.section&.course&.title }
                   .compact + courses.map(&:title)
  end  
  
  def can_be_destroyed?
    return false if courses.any? || course_lections.any?
    true
  end  
  
  private
  
  def make_copy
    owner.files.new({content_id: self.content_id,
                     content_type: self.content_type,
                     position: 0,
                     name: [I18n.t("copy_of"), self.name].join(" ")})
  end 
  
  def destroy_content
    return unless content
    copies = owner.files.where(content_id: self.content_id,
                               content_type: self.content_type)
                        .where.not(id: self.id)                                  
    content.discard unless copies.any?                           
  end   
  
end  
