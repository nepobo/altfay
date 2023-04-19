# frozen_string_literal: true

module Emailer
  extend ActiveSupport::Concern

  # Sends account activation email.
  def send_activation_email(user, token)
    begin
      SendActivationEmailJob.perform_async(user, user_verification_link(token))
    rescue => e
      Rollbar.error(e)
      logger.error "Support: Error in email delivery: #{e}"
      flash[:alert] = I18n.t(params[:message], default: I18n.t("delivery_error"))
    else
      flash[:success] = I18n.t("email_sent", email_type: t("verify.verification"))
    end
  end

  # Sends password reset email.
  def send_password_reset_email(user, token)
    begin
      SendResetPasswordEmailJob.perform_async(user, reset_link(token))
    rescue => e
      Rollbar.error(e)
      logger.error "Support: Error in email delivery: #{e}"
      flash[:alert] = I18n.t(params[:message], default: I18n.t("delivery_error"))
    else
      flash[:success] = I18n.t("email_sent", email_type: t("reset_password.subtitle"))
    end
  end

  private

  # Returns the link the user needs to click to verify their account
  def user_verification_link(token)
    edit_account_activation_url(token: token)
  end

  def reset_link(token)
    edit_password_reset_url(token)
  end
end