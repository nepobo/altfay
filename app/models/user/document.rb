class User::Document < ApplicationRecord
  include Discard::Model
  
  self.table_name = 'user_documents'
  
  #default_scope -> { kept }
  
  attr_accessor :file
  
  enum status: [ :uploaded, :ready, :failed ]
  
  belongs_to :owner, class_name: 'User', foreign_key: :user_id
  
  before_save :set_file_uid, if: :file_url_change_to_be_saved
  before_destroy :destroy_document_on_media_server
  after_create -> { uploaded! }
  after_create :create_document_on_media_server
  
  validates :title, presence: true
  validates :description, length: { maximum: 500 }
  validate :file_presence
                                           
  mount_uploader :attachment, UserDocumentsAttachmentUploader
  
  scope :free, -> { where(access_level: 0) }
  scope :ordered, -> { order(:title) }
  scope :search_by_title, 
    -> (query) { where("lower(user_documents.title) LIKE ?", "%#{query.try(:downcase)}%") }
  scope :find_by_tutor, -> (tutor_id) { where(user_id: tutor_id) }  
  scope :ready_for_sharing, -> { where(status: "ready") }        
    
  def url
    return attachment.url if attachment.present?
    [app_config.media_server_url, 
     "documents/", 
     self.file_uid, 
     "?t=#{self.title}"].join
  end
      
  def ready?
    status == "ready"
  end
  
  def failed?
    status == "failed"
  end
  
  def original_file_name
    return attachment.file.filename if attachment.present?
    self.file_orig_name
  end
  
  def file_extension
    return "" if self.file_orig_name.blank?
    match_data = self.file_orig_name.match(/.{1}[a-zA-Z0-9]{1,5}$/)
    match_data.present? ? match_data[0] : ""
  end
  
  def title_with_extension
    [self.title, file_extension].join
  end
  
  def image_url
    ""
  end
  
  def image?
    self.file_type&.include?('image/')
  end  
  
  private 
  
  def file_presence
    unless file_url.present? && file_orig_name.present?
      errors.add :file, I18n.t("video.errors.file_cant_be_blank")
    end   
  end  
  
  def set_file_uid                                            
    self.file_uid = self.file_url.gsub(app_config.media_server_upload_endpoint, "")
  rescue => e  
    logger.error(e.inspect)  
  end
    
  def destroy_document_on_media_server
    return if attachment.present? #don't send request on media server if document was uploaded with old method
    unless Media::DestroyDocument.new(self).perform
      errors.add :base, I18n.t("document.errors.unable_to_destroy")
      throw(:abort) 
    end   
  end
   
  def create_document_on_media_server
    Media::CreateDocument.new(self).perform
  end                                                
end
