class Api::V1::VideosController < ApiBaseController
  before_action :find_video
  
  def update_transcoding_status
    if params[:status] == 'ready' 
      @video.ready!
      @video.update_attributes(multiformat: params[:multiformat] || false, 
                               duration: params[:duration] || 0)
    elsif params[:status] == 'transcoding'
      @video.transcoding!  
    else 
      @video.failed!
      begin
        AdminMailer.transcode_video_error(@video).deliver_now
      rescue => e
        logger.error e.message
      end    
    end
        
    render json: { success: true }, status: 200
  rescue => e
    logger.error e.message
    logger.error e.backtrace
    render json: { success: false }, status: 500   
  end
  
  def update_duration
    if @video && @video.update_attributes(duration: params[:duration])  
      render json: { success: true }, status: 200
    else
      render json: { success: false }, status: 500
    end  
  end
  
  private
  
  def find_video
    @video = Storage::Video.kept.where(file_uid: params[:id]).last
  end   

end
