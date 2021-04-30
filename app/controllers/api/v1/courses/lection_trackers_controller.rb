class Api::V1::Courses::LectionTrackersController < DashboardApiController
  respond_to :json
  
  before_action :find_course_license
  
  def index
    @trackers = @license.lection_trackers
  end
      
  def create
    lection = @course.lections.find params[:lection_id]
    @tracker = update_or_create_tracker(lection)
    if @tracker
      @tracker.complete if lection.content && 
                           !lection.content.video?  
      render partial: 'tracker', locals: { tracker: @tracker }                 
    else  
      render json: { success: false }
    end
  end  

  def complete_lection
    lection = @course.lections.find params[:lection_id]
    @tracker = update_or_create_tracker(lection)
    
    if @tracker && @tracker.complete
      render partial: 'tracker', locals: { tracker: @tracker } 
    else
      render json: { success: false }
    end
  end
  
  private
  
  def find_course_license
    @course = Course::Entity.find params[:course_id]
    @license = current_user.course_licenses.find_by_course_id @course.id
  end
  
  def update_or_create_tracker(lection)
    tracker = @license.lection_trackers.where(lection_id: lection.id)
                                       .first
    if tracker 
      tracker.update_attributes(last_visited_at: Time.zone.now)
      return tracker
    end                                     
    
    @license.lection_trackers.create(lection_id: lection.id,
                                     last_visited_at: Time.zone.now)
  end     
  
end 