class RegistrationsController < ApplicationController
  include Emailer
  
  before_action :ensure_unauthenticated, only: [:new, :create]
  skip_before_action :ensure_user_logged_in
  
  def new
    @registration = Registration.new
  end
  
  def create
    @registration = Registration.new(registration_params)
	  if @registration.register
      send_activation_email(@registration.user, @registration.user.create_activation_token)
      login(@registration.user)
    else
      render :new, status: 422
    end     
  end
  
  private

  def ensure_unauthenticated
    redirect_to(tutor_contacts_path) && return if current_user
  end

  def registration_params
    params.require(:registration).permit(:first_name, :last_name, :email, 
                                         :phone, :password, :password_confirmation,
                                         :accepted_terms, :time_zone, :tutor_id,
                                         :language, :company_id, :company_group_id,
                                         :company_subject_ids)
  end
end
  
