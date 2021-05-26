class InquiriesController < ApplicationController
  skip_before_action :ensure_user_logged_in
  
  def new
    @inquiry = Inquiry.new
  end  
  
  def create
    @inquiry = Inquiry.new(params[:inquiry].permit(:name, :email, :message))
    if verify_recaptcha(model: @inquiry) && @inquiry.save
      AdminMailer.new_inquiry(@inquiry).deliver_later
      flash[:success] = t('.successfully_sent')
      #redirect_to(contacts_path) && return
    else
      flash[:notice] = t('.prove_you_are_human')
      #flash.now[:notice] = t('.prove_you_are_human')
      #render 'new'
    end
    redirect_to contacts_path
  end  

end  