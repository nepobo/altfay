class Pupil::VideosController < ApplicationController
  before_action :find_video, only: :show
  
  respond_to :html, :json
    
  def show
    if @time_stamp.present? 
      @video_title = [@video.title, @time_stamp.title].join(". ")
      @url = @time_stamp.url
    else 
      @video_title = @video.user_file&.name || @video.title
      @url = @video.url
    end
    respond_modal_with @video
  end  
  
  private
  
    def find_video
      @video = User::Video.find params[:id] 
      #User::Video.accessible_for(current_user).find params[:id]
      @time_stamp = @video.time_stamps.find_by_id params[:ts] if params.key?(:ts)
    end  
end
