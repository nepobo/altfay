class Api::V1::Courses::LectionTrackingsController < DashboardApiController
  respond_to :json
  
  before_action :find_course
  
  def index
    lection = Course::Lection.find params[:lection_id]
    @trackings = lection.trackings.for_user(current_user)
  end
      
  def create
    lection = @course.lections.find params[:lection_id]
    @tracking = @course.lection_trackings.new(user_id: current_user.id,
                                              lection_id: lection.id)
    
    if @tracking.save
      @tracking.complete unless lection.content.video?  
      render partial: 'tracking', locals: { tracking: @tracking }                 
    else  
      render json: @tracking.errors, status: :unprocessable_entity 
    end
  end  

  def complete_lection
    @tracking = @course.lection_trackings.where(user_id: current_user.id, 
                                                lection_id: params[:lection_id])
                                         .first      
    
    if @tracking.complete
      render partial: 'tracking', locals: { tracking: @tracking } 
    else
      render json: @tracking.errors, status: :unprocessable_entity 
    end
  end
  
  private
  
  def find_course
    @course = Course::Entity.find params[:course_id]
  end   
  
end 