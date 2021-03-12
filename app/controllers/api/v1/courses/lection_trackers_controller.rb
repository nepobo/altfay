class Api::V1::Courses::LectionTrackersController < DashboardApiController
  respond_to :json
  
  before_action :find_course
  
  def index
    lection = Course::Lection.find params[:lection_id]
    @trackers = lection.trackers.for_user(current_user)
  end
      
  def create
    lection = @course.lections.find params[:lection_id]
    @tracker = @course.lection_trackers.new(user_id: current_user.id,
                                            lection_id: lection.id)
    
    if @tracker.save
      @tracker.complete unless lection.content.video?  
      render partial: 'tracker', locals: { tracker: @tracker }                 
    else  
      render json: @tracker.errors, status: :unprocessable_entity 
    end
  end  

  def complete_lection
    @tracker = @course.lection_trackers.where(user_id: current_user.id, 
                                              lection_id: params[:lection_id])
                                       .first      
    
    if @tracker.complete
      render partial: 'tracker', locals: { tracker: @tracker } 
    else
      render json: @tracker.errors, status: :unprocessable_entity 
    end
  end
  
  private
  
  def find_course
    @course = Course::Entity.find params[:course_id]
  end   
  
end 