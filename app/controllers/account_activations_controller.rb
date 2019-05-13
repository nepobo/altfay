# frozen_string_literal: true

class AccountActivationsController < ApplicationController
  include Verifier

  before_action :ensure_unauthenticated
  before_action :find_user

  # GET /account_activations
  def new
    render :verify
  end
  
  def request_code
    sms = SmsService.new({ user: @user,
                           phone: user_params[:phone] })

    if sms.perform
      render "pin_validation/phone_verification"
    else
      flash[:error] = sms.error_message
      redirect_back_or account_activation_path(@user)
    end
  end  

  # GET /account_activations/edit
  def edit
    if @user && !@user.activated? && @user.authenticated?(:activation, params[:token])
      @user.activate

      flash[:success] = I18n.t("verify.activated") + " " + I18n.t("verify.signin")
    else
      flash[:alert] = I18n.t("verify.invalid")
    end

    redirect_to root_url
  end

  # GET /account_activations/resend
  def resend
    if @user.activated?
      flash[:alert] = I18n.t("verify.already_verified")
    else
      begin
        @user.send_activation_email(user_verification_link)
      rescue => e
        logger.error "Error in email delivery: #{e}"
        flash[:alert] = I18n.t(params[:message], default: I18n.t("delivery_error"))
      else
        flash[:success] = I18n.t("email_sent")
      end
    end

    redirect_to(root_path)
  end

  private

  def ensure_unauthenticated
    redirect_to current_user.main_room if current_user
  end
  
  def user_params
    params.require(:user).permit(:phone)
  end

  def find_user
    @user = User.find_by!(uid: params[:user_uid])
  end
end
