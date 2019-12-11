ActiveAdmin.register_page 'Recordings' do
  menu false
    
  controller do
    layout 'active_admin'
    
    def index
      @meeting = Meeting.find_by_uid params[:meeting_id]
      @recordings = @meeting.recordings
    end
  end
end
