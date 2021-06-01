class Tutor::VideosController < ApplicationController
  before_action :find_video, only: :show
  
  respond_to :html, :json
    
  def show
    @time_stamp = @video.time_stamps.find_by_id params[:ts] if params.key?(:ts)
    if @time_stamp.present? 
      @video_title = [@video.title, @time_stamp.title].join(". ")
    else 
      @video_title = @video.user_file&.name || @video.title
    end
    respond_modal_with @video
  end
  
  def retranscode
    unless current_user.admin?
      redirect_back(fallback_location: root_path)
      return
    end
      
    @video = Storage::Video.find params[:id]
    Media::RetranscodeVideo.new(@video).perform
    redirect_back(fallback_location: root_path)
  end   
  
  private
  
    def find_video
      @video = current_user.videos.find params[:id]
    end  
end
