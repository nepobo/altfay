class Market::LineItemsController < ApplicationController
  skip_before_action :ensure_user_logged_in
  skip_before_action :verify_authenticity_token, only: :subscribe

  def create
    course = Course::Entity.find params[:course_id]
    
    unless current_order.courses.include?(course)
      line_item = current_order.line_items.new
      line_item.content_id = course.id
      line_item.content_type = course.class.name
      line_item.save
    end

    redirect_to cart_path
  end
  
  def destroy
    line_item = current_order.line_items.find params[:id]
    line_item.destroy
    redirect_to cart_path
  end    
end  