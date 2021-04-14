class Api::V1::TransformationCourseBooksController < ApiBaseController
  skip_before_action :authorize, only: :get_status
  
  def update_status
    book = Course::Transformation::Book.find params[:id]
    if params[:status] == 'ready' 
      book.ready!
      NotificationsChannelBroadcast
      .new(user: book.license&.user)
      .send_transformation_book_generation_success
    else 
      book.failed!
      NotificationsChannelBroadcast
      .new(user: book.license&.user)
      .send_transformation_book_generation_error
    end    
    render json: { success: true }, status: 200
  rescue => e
    logger.error e.message
    logger.error e.backtrace
    render json: { success: false }, status: 500   
  end
  
  def get_status
    book = Course::Transformation::Book.find params[:id]
    render json: {status: book.status}
  end  

end
