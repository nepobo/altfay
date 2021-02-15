class Market::OrdersController < ApplicationController
  skip_before_action :ensure_user_logged_in, only: :cart
  
  layout 'application_fullwidth'
  
  def create
    course = Course::Entity.find params[:course_id]
    
    unless current_user.tutor_courses.include?(course)
      order = current_user.orders.create
      
      line_item = order.line_items.new
      line_item.content_id = course.id
      line_item.content_type = course.class.name
      line_item.save
      
      license = current_user.course_licenses.new(course_id: course.id, 
                                                 order_id: order.id)
      order.completed! if license.save                                           
    end

    redirect_to pupil_courses_path
  end    

end  