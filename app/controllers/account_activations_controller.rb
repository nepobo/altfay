# frozen_string_literal: true

class AccountActivationsController < ApplicationController
  include Verifier

  before_action :ensure_unauthenticated
  before_action :find_user

  def new
    render :request_code
  end
  
  def request_code
    sms = SmsService.new({ user: @user,
                           phone: params[:phone] })

    if sms.perform
      render :submit_code
    else
      flash[:alert] = sms.error_message
      redirect_back_or account_activation_path(@user)
    end
  end
  
  def submit_code
    v = ValidatePin.new(params[:code], @user)

    if v.perform
      @user.activate
      flash[:success] = I18n.t("verify.activated")
      login(@user)
    else
      flash[:alert] = v.error_message
      redirect_to account_activation_url(@user)
    end
  end  

  # GET /account_activations/edit
  #def edit
  #  if @user && !@user.activated? && @user.authenticated?(:activation, params[:token])
  #    @user.activate
  #
  #      flash[:success] = I18n.t("verify.activated") + " " + I18n.t("verify.signin")
  #  else
  #    flash[:alert] = I18n.t("verify.invalid")
  #  end
  #
  #  redirect_to root_url
  #end

  # GET /account_activations/resend
  #def resend
  #  if @user.activated?
  #    flash[:alert] = I18n.t("verify.already_verified")
  #  else
  #    begin
  #      @user.send_activation_email(user_verification_link)
  #    rescue => e
  #      logger.error "Error in email delivery: #{e}"
  #      flash[:alert] = I18n.t(params[:message], default: I18n.t("delivery_error"))
  #    else
  #      flash[:success] = I18n.t("email_sent")
  #    end
  #  end
  #
  #  redirect_to(root_path)
  #end

  private

  def ensure_unauthenticated
    redirect_to current_user.main_room if current_user
  end
  
  def find_user
    @user = User.find_by!(uid: params[:user_uid])
  end
end
