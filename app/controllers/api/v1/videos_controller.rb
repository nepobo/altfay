module Api
  module V1
    class VideosController < ApiBaseController
      
      def update_transcoding_status
        video = User::Video.find_by_file_uid params[:id]
        if params[:status] == "ready" 
          video.ready!
        else 
          video.failed!
        end    
        render json: { success: true }, status: 200
      rescue => e
        logger.error e.message
        logger.error e.backtrace
        render json: { success: false }, status: 500   
      end

    end
  end
end
