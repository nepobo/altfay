class PasswordResetsController < ApplicationController
  skip_before_action :ensure_user_logged_in
  before_action :find_user,  only: [:edit, :update]
  before_action :authenticated?, only: [:edit, :update]
  
  def index
    redirect_to new_password_reset_path
  end

  def create
    @user = User.find_by_phone_number(params[:password_reset][:phone])
    if @user
      session[:pr_user_id] = @user.id
      
      sms = SmsService.new({ user: @user,
                             action_type: 'reset_password' })

      if sms.perform
        redirect_to verify_code_password_resets_path
      else
        @error = sms.error_message
        render :new, status: 422
      end
    else
      flash[:alert] = t('no_user_phone_exists')
      redirect_to new_password_reset_path
    end
  end

  def edit
  end
  
  def verify_code
    @user = User.find_by_id session[:pr_user_id]
  end  
  
  def verify
    @user = User.find_by_id session[:pr_user_id]
    
    v = PinValidator.new(params[:code], @user)

    if v.perform
      redirect_to edit_password_reset_path(@user)
      session[:authenticated] = true
    else
      flash[:alert] = v.error_message
      redirect_to verify_code_password_resets_path
    end
  end  

  def update
    if params[:user][:password].empty?
      @error = t('password_empty_notice')
      render 'edit', status: 422
    elsif params[:user][:password].length < 6
      @error = t('password_short_notice')
      render 'edit', status: 422  
    elsif params[:user][:password] != params[:user][:password_confirmation]
      @error = t('password_different_notice')
      render 'edit', status: 422
    elsif @user.save_password(user_params)
      session[:authenticated] = false
      session.delete(:pr_user_id)
      flash[:success] = t('password_reset_success')
      redirect_to root_url
    else
      @error = t('unable_to_change_password')
      render 'edit', status: 422
    end
  end

  private

  def find_user
    @user = User.find_by_uid params[:id] 
  end

  def user_params
    params.require(:user).permit(:password, :password_confirmation)
  end
  
  def authenticated?
    redirect_to not_found_page_path unless session[:authenticated]
  end  
end
