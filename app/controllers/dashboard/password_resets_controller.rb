# frozen_string_literal: true

class Dashboard::PasswordResetsController < DashboardController
  skip_before_action :ensure_user_logged_in
  before_action :find_user,  only: [:edit, :update]
  before_action :authenticated?, only: [:edit, :update]
  
  layout "login"

  def index
    flash[:alert] = "testing toastr flash messages"
    redirect_to new_dashboard_password_reset_path
  end

  def create
    @user = User.find_by_phone_number(params[:password_reset][:phone])
    if @user
      sms = SmsService.new({ user: @user,
                             action_type: "reset_password" })

      if sms.perform
        render :verify_code
      else
        flash.now[:alert] = sms.error_message
        render :new
      end
    else
      flash[:alert] = I18n.t("no_user_phone_exists")
      redirect_to new_dashboard_password_reset_path
    end
  end

  def edit
  end
  
  def verify
    @user = User.find_by_phone_number params[:phone]
    v = ValidatePin.new(params[:code], @user)

    if v.perform
      redirect_to edit_dashboard_password_reset_path(@user)
      session[:authenticated] = true
    else
      flash.now[:alert] = v.error_message
      render :verify_code
    end
  end  

  def update
    if params[:user][:password].empty?
      flash[:alert] = I18n.t("password_empty_notice")
      render 'edit'
    elsif params[:user][:password].length < 6
      flash.now[:alert] = I18n.t("password_short_notice")
      render 'edit'  
    elsif params[:user][:password] != params[:user][:password_confirmation]
      flash.now[:alert] = I18n.t("password_different_notice")
      render 'edit'
    elsif @user.save_password(user_params)
      session[:authenticated] = false
      flash[:success] = I18n.t("password_reset_success")
      redirect_to dashboard_root_url
    else
      flash.now[:alert] = I18n.t("unable_to_change_password")
      render 'edit'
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
    redirect_to dashboard_not_found_page_path unless session[:authenticated]
  end  
end
