class Api::V1::DocumentsController < ApiBaseController
  
  def update_status
    document = Storage::Document.find_by_file_uid params[:id]
    if params[:status] == "ready" 
      document.ready!
    else 
      document.failed!
    end    
    render json: { success: true }, status: 200
  rescue => e
    logger.error e.message
    logger.error e.backtrace
    render json: { success: false }, status: 500   
  end

end
