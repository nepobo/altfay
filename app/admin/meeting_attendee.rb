ActiveAdmin.register Meeting::Attendee do
  belongs_to :meeting, finder: :find_by_uid
  
  permit_params :user_id, :meeting_id
  
  actions :index, :new, :create, :edit, :update, :destroy
  
  index do
    selectable_column
    id_column
    column :user
    column :created_at
    actions
  end
  
  filter :user
  
  form do |f|
    f.semantic_errors *f.object.errors.keys
    f.inputs do
      f.input :user, collection: @users
      f.input :meeting, collection: @meetings
    end
    f.actions
  end
  
  controller do
    def new
      @meeting = Meeting.find_by_uid params[:meeting_id]
      @meeting_attendee = @meeting.attendees.new
      @users = @meeting.owner.pupils.ordered
      @meetings = @meeting.owner.meetings
    end
    
    def edit
      @meeting = Meeting.find_by_uid params[:meeting_id]
      @meeting_attendee = @meeting.attendees.find params[:id]
      @users = @meeting.owner.pupils.ordered
      @meetings = @meeting.owner.meetings
    end
  end
  
end  
