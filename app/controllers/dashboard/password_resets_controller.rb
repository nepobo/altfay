# frozen_string_literal: true

class Dashboard::PasswordResetsController < DashboardController
  before_action :disable_password_reset, unless: -> { Rails.configuration.enable_email_verification }
  before_action :find_user,   only: [:edit, :update]
  before_action :valid_user, only: [:edit, :update]
  before_action :check_expiration, only: [:edit, :update]

  def index
  end

  def create
    @user = User.find_by(email: params[:password_reset][:email].downcase)
    if @user
      @user.create_reset_digest
      @user.send_password_reset_email(reset_link)
      flash[:success] = I18n.t("email_sent")
      redirect_to dashboard_root_path
    else
      flash[:alert] = I18n.t("no_user_email_exists")
      redirect_to dashboard_new_password_reset_path
    end
  rescue => e
    logger.error "Error in email delivery: #{e}"
    redirect_to dashboard_root_path, alert: I18n.t(params[:message], default: I18n.t("delivery_error"))
  end

  def edit
  end

  def update
    if params[:user][:password].empty?
      flash.now[:alert] = I18n.t("password_empty_notice")
      render 'edit'
    elsif params[:user][:password].length < 6
      flash.now[:alert] = I18n.t("password_short_notice")
      render 'edit'  
    elsif params[:user][:password] != params[:user][:password_confirmation]
      flash.now[:alert] = I18n.t("password_different_notice")
      render 'edit'
    elsif current_user.change_password(user_params)
      flash[:success] = I18n.t("password_reset_success")
      redirect_to dashboard_root_path
    else
      flash.now[:alert] = I18n.t("unable_to_change_password")
      render 'edit'
    end
  end

  private

  def find_user
    @user = User.find_by(email: params[:email])
  end

  def current_user
    @user
  end

  def user_params
    params.require(:user).permit(:password, :password_confirmation)
  end

  # Checks expiration of reset token.
  def check_expiration
    if current_user.password_reset_expired?
      redirect_to new_dashboard_password_reset_url, alert: I18n.t("expired_reset_token")
    end
  end

  def reset_link
    request.base_url + edit_dashboard_password_reset_path(@user.reset_token, email: @user.email)
  end

  # Confirms a valid user.
  def valid_user
    unless current_user.authenticated?(:reset, params[:id])
      redirect_to dashboard_root_url
    end
  end

  def disable_password_reset
    redirect_to '/404'
  end
end
