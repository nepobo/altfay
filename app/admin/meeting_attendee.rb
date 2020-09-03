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
      f.input :user, as: :select, collection: Meeting.find_by_uid(params[:meeting_id])
                                                     .owner
                                                     .pupils
                                                     .ordered  
      f.input :meeting, as: :select, collection: Meeting.find_by_uid(params[:meeting_id])
                                                        .owner
                                                        .meetings
    end
    f.actions
  end
  
  controller do
    def new
      @meeting = Meeting.find_by_uid params[:meeting_id]
      @meeting_attendee = @meeting.attendees.new
    end
    
    def edit
      @meeting = Meeting.find_by_uid params[:meeting_id]
      @meeting_attendee = @meeting.attendees.find params[:id]
    end
  end
  
end  
