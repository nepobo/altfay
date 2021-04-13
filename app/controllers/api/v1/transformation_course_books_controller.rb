class Api::V1::TransformationCourseBooksController < ApiBaseController
  
  def update_status
    book = Course::Transformation::Book.find params[:id]
    if params[:status] == 'ready' 
      book.ready!
    else 
      book.failed!
    end    
    render json: { success: true }, status: 200
  rescue => e
    logger.error e.message
    logger.error e.backtrace
    render json: { success: false }, status: 500   
  end

end
