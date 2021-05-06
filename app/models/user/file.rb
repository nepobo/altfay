class User::File < ApplicationRecord
  include Discard::Model
  
  #default_scope -> { kept }
  
  self.table_name = "user_files"
  
  JOIN_SQL = "LEFT OUTER JOIN user_videos ON user_videos.id = user_files.content_id
              AND user_files.content_type = 'User::Video'
              LEFT OUTER JOIN user_documents ON user_documents.id = user_files.content_id
              AND user_files.content_type = 'User::Document'"
  
  belongs_to :owner, class_name: 'User', 
                     foreign_key: :user_id
  belongs_to :creator, class_name: 'User', 
                       foreign_key: :creator_id,
                       required: false                      
  belongs_to :content, polymorphic: true
  belongs_to :folder, class_name: 'User::FileFolder', 
                      foreign_key: :folder_id,
                      required: false
                      
  has_many :group_contents, as: :contentable, 
                            class_name: 'User::Group::Content',
                            dependent: :destroy
  has_many :groups, through: :group_contents
  has_many :chat_message_attachments, 
           as: :attachment,
           class_name: 'Chat::MessageAttachment',
           dependent: :nullify
  has_many :user_homework_attachments, 
           as: :attachable,
           class_name: 'User::Homework::Attachment',
           dependent: :destroy
  has_many :user_homework_submission_attachments, 
           as: :attachable,
           class_name: 'User::Homework::SubmissionAttachment',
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
  scope :videos, -> { where(content_type: 'User::Video') }  
  
  delegate :url, :image_url, :file_type, :duration, to: :content, allow_nil: true
  
  def self.with_name(name)
    return none unless name
    where("name ILIKE ?", "%#{name}%")       
  end
  
  def self.with_file_url(url)
    return nil unless url
    joins(JOIN_SQL)
    .where("user_videos.file_url = ? OR user_documents.file_url = ?", url, url) 
  end
  
  def self.accessible_for(user, tutor_id=nil, search=nil)
    groups_list = if tutor_id.present? 
      user.tutor_groups.where(user_id: tutor_id)
    else 
      user.tutor_groups
    end  
    groups_file_ids = User::Group::Content
                         .joins(:group)
                         .includes(contentable: :content)
                         .where(contentable_type: "User::File",
                               user_groups: {id: groups_list.pluck(:id)}
                               )
                         .map(&:contentable)
                         .compact
                         .map(&:id)
    base_scope = where(id: groups_file_ids)
    search.present? ? base_scope.with_name(search) : base_scope
  end
    
  def video?
    self.content_type == 'User::Video'
  end
  
  def document?
    self.content_type == 'User::Document'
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
    folders_to_copy = owner.file_folders.where(id: f_ids)
    folders_to_copy.each do |folder|
      new_file = make_copy
      new_file.folder_id = folder.id
      new_file.save
    end  
  end
  
  def move(from_folder:, to_folder:)
    return false unless to_folder
    self.folder_id = owner.file_folders.find(to_folder)&.id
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
    copies = owner.files.where(content_id: self.content_id,
                               content_type: self.content_type)
                        .where.not(id: self.id)                                  
    content.discard unless copies.any?                           
  end   
  
end  
