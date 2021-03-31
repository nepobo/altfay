class Market::OrdersController < ApplicationController  
  skip_before_action :verify_authenticity_token, only: :process_payment
  skip_before_action :ensure_user_logged_in, only: :process_payment
  skip_before_action :ensure_user_activated?, only: :process_payment
  skip_before_action :set_locale, only: :process_payment
  
  def create
    course = Course::Entity.find params[:course_id]
    
    unless course
      redirect_to courses_path, alert: t('.unable_to_find')
      return
    end  
    
    if current_user.licensed_courses.include?(course)
      flash[:notice] = t('.has_been_bought')
      redirect_to(courses_path) && return                                           
    else
      order = Shop::CreateCourseOrder.new(current_user, course).perform
      
      unless order.present?
        redirect_to courses_path, alert: t('.unable_to_create_order')
        return
      end
      
      redirect_to order_path(order) 
    end
  end
  
  def create_free
    course = Course::Entity.find params[:course_id]
    
    redirect_to(courses_path, alert: t('.unable_to_find')) unless course
    redirect_to(courses_path, alert: t('.payment_is_needed')) unless course.free?

    if course.generate_license_for(user: current_user)
      redirect_to pupil_course_path(course)
    else  
      flash[:alert] = t('.unable_to_start_course')
      redirect_back(fallback_location: courses_path)
    end
  end   
  
  def show
    @order = current_user.orders.find_by_number params[:id]
  end
  
  def process_payment
    @order = Shop::Order.find_by_number params[:id]
    
    if Rails.env.development?
      @order.complete!
      redirect_to complete_order_path(@order)
      return
    end  
    
    Rails.logger.error params.inspect
    Rails.logger.error request.remote_ip
    
    #unless request.remote_ip == '191.191.76.137'
    #  head(:forbidden) && return
    #end
    # staging ip 195.191.76.137
    
    payment = @order.payments.new(response_code: params['ResponseCode'],
                                  reason_code: params['ReasonCode'],
                                  reason_code_description: params['ReasonCodeDesc']
                                 )                             
    
    if params['ResponseCode'] == 1 && @order.signature != params['Signature']
       Rails.logger.error "Signature is invalid"
       head(:forbidden) && return
    end  
    
    if payment.save
      @order.complete! if payment.successful?
      head :ok
    else
      Rails.logger.error payment.errors.full_messages
      render text: 'error', status: :unprocessable_entity
    end                                 
  end
  
  def complete
    @order = current_user.orders.find_by_number params[:id]
    
    unless @order.completed?
      render(:payment_failed) && return
    end  
     
    render :payment_ok
  end  

end  