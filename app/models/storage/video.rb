class Storage::Video < ApplicationRecord
  include Discard::Model
    
  #default_scope -> { kept }
  
  attr_accessor :file
  
  enum status: [ :uploaded, :transcoding, :ready, :failed ]
  
  belongs_to :owner, class_name: 'User', 
                     foreign_key: :user_id
  
  has_one :user_file, as: :content, 
                      class_name: 'Storage::File'                      
                        
  has_many :time_stamps, class_name: 'Storage::Video::TimeStamp', 
                         foreign_key: :video_id,
                         dependent: :destroy
                         
  has_many :group_contents, as: :contentable, 
                            class_name: 'Group::Content',
                            dependent: :destroy
                            
  has_many :groups, through: :group_contents                       
  
  before_save :set_file_uid, if: :file_url_change_to_be_saved
  before_destroy :destroy_video_on_media_server
  after_save :update_default_time_stamp, if: :saved_change_to_title
  after_create :create_default_time_stamp
  after_create :create_video_on_media_server
    
  validates :title, presence: true
  validates :file_uid, uniqueness: true
  validates :description, length: { maximum: 500 }
  validate :file_presence
  
  scope :ordered, -> { order(:position, :title) }
  scope :with_title, -> (title) { where("title ILIKE ?", "%#{title}%") }
  scope :find_by_tutor, -> (tutor_id) { where(user_id: tutor_id) }
  scope :free, -> { where(access_level: 0) }
  scope :ready_for_sharing, -> { where(status: "ready") }
                                               
  def self.find_by_time_stamp_title(title)
     joins(:time_stamps)
      .where("storage_video_time_stamps.title ILIKE ?", "%#{title}%")
      .order("users.id, storage_videos.position, storage_videos.title")
  end
  
  def url
    [app_config.media_server_url, "videos/", self.file_uid].join
  end
    
  def dash_manifest_url(rate=nil)
    file_name = rate.present? ? 
                "/#{self.file_uid}_#{rate}.mp4" :
                "/#{self.file_uid}.mp4"
                
    folder_path = rate.present? ?
                  "content/#{self.user_id}/#{self.file_uid}" : 
                  "content/#{self.user_id}" 
                
    [app_config.video_stream_url, folder_path, file_name, "/manifest.mpd"].join
  end
    
  def hls_manifest_url(rate=nil)
    file_name = rate.present? ? 
                "/#{self.file_uid}_#{rate}.mp4" :
                "/#{self.file_uid}.mp4"
    
    folder_path = rate.present? ?
                  "content_hls/#{self.user_id}/#{self.file_uid}" : 
                  "content_hls/#{self.user_id}"             
                
    [app_config.video_stream_url, folder_path, file_name, "/index.m3u8"].join
  end
   
  def image_url
    return dev_image_url if Rails.env.development?
    [app_config.media_server_url, 
     'video_images/', 
     "#{self.user_id}/",
     self.file_uid,
     ".jpg?t=#{self.updated_at.to_i}"].join
  end
  
  def dev_image_url
    [app_config.media_server_url, 
     "videos/", 
     self.file_uid, 
     "/get_image"].join
  end  
  
  def ready?
    status == 'ready'
  end
  
  def failed?
    status == 'failed'
  end
  
  def transcoding?
    ['uploaded', 'transcoding'].include?(status)
  end
  
  def file_extension
    return "" if self.file_orig_name.blank?
    match_data = self.file_orig_name.match(/.{1}[a-zA-Z0-9]{1,5}$/)
    match_data.present? ? match_data[0] : ""
  end
  
  def title_with_extension
    [self.title, file_extension].join
  end  
    
  private 
  
   def file_presence
     unless file_url.present? && file_orig_name.present?
       errors.add :file, I18n.t('video.errors.file_cant_be_blank')
     end   
   end  
  
   def set_file_uid                                            
     self.file_uid = self.file_url.gsub(app_config.media_server_upload_endpoint, "")
   rescue => e  
     logger.error(e.inspect)  
   end
  
   def create_default_time_stamp
     time_stamps.create(title: self.title, default: true)
   end
  
   def destroy_video_on_media_server
     unless Media::DestroyVideo.new(self).perform
       errors.add :base, I18n.t('video.errors.unable_to_destroy')
       throw(:abort) 
     end
     #Media::DestroyVideo.new(self).perform
   end
   
   def create_video_on_media_server
     transcoding!
     Media::CreateVideo.new(self).perform
   end   
  
   def update_default_time_stamp
     ts = time_stamps.default.first
     return unless ts
     ts.update_attributes(title: self.title)
   end   
end
