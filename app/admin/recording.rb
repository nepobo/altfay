ActiveAdmin.register_page 'Recordings' do
  menu false
    
  controller do
    layout 'active_admin'
    
    def index
      @room = Room.find_by_uid params[:room_id]
      @recordings = @room.recordings
    end
  end
end
