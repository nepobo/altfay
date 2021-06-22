class Push::AndroidSender
    
  def initialize(registration_ids = [], 
                 title = '', 
                 message = '',
                 link = '',
                 tag = '')
    @registration_ids = registration_ids
    @message = message
    @title = title
    @link = link
    @tag = tag
  end

  def perform
    n = Rpush::Gcm::Notification.new
    n.app = Rpush::Gcm::App.find_by_name 'android_app'    
    n.registration_ids = @registration_ids
    n.priority = 'high'
    n.content_available = true
    n.notification = { 
      body: @message,
      title: @title,
      click_action: "Open_URI"
    }
    n.notification[:tag] = @tag unless @tag.blank?
    n.data = {
      uri: @link  
    }                 
    n.save!
  end
end
