class Api::V1::Courses::LectionTrackersController < DashboardApiController
  respond_to :json
  
  before_action :find_course
  
  def index
    lection = Course::Lection.find params[:lection_id]
    @trackers = lection.trackers.for_user(current_user)
  end
      
  def create
    lection = @course.lections.find params[:lection_id]
    @tracker = update_or_create_tracker(lection)
    if @tracker
      @tracker.complete unless lection.content.video?  
      render partial: 'tracker', locals: { tracker: @tracker }                 
    else  
      render json: { success: false }
      #render json: @tracker.errors, status: :unprocessable_entity 
    end
  end  

  def complete_lection
    @tracker = @course.lection_trackers.where(user_id: current_user.id, 
                                              lection_id: params[:lection_id])
                                       .first      
    
    if @tracker.complete
      render partial: 'tracker', locals: { tracker: @tracker } 
    else
      render json: { success: false }
      #render json: @tracker.errors, status: :unprocessable_entity 
    end
  end
  
  private
  
  def find_course
    @course = Course::Entity.find params[:course_id]
  end
  
  def update_or_create_tracker(lection)
    tracker = @course.lection_trackers.where(user_id: current_user.id, 
                                             lection_id: lection.id)
                                      .first
    if tracker 
      tracker.update_attributes(last_visited_at: Time.zone.now)
      return tracker
    end                                     
    
    @course.lection_trackers.create(user_id: current_user.id,
                                    lection_id: lection.id,
                                    last_visited_at: Time.zone.now)
  end     
  
end 