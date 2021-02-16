class Market::OrdersController < ApplicationController  
  layout 'application_fullwidth'
  
  def create
    course = Course::Entity.find params[:course_id]
    
    unless course
      redirect_to courses_path, alert: t('.unable_to_find')
      return
    end  
    
    if current_user.licensed_courses.include?(course)
      flash[:notice] = t('.has_been_bought')                                           
    else
      order = Shop::CreateCourseOrder.new(current_user, course).perform
      
      unless order
        redirect_to(courses_path, alert: t('.unable_to_create_order'))
        return
      end 
    end

    redirect_to order_path(order)
  end 
  
  def show
    @order = current_user.orders.find_by_number params[:id]
  end   

end  