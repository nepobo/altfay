class SendResetPasswordEmailJob
  include SuckerPunch::Job

  def perform(user, reset_link)
    begin
      UserMailer.password_reset(user, reset_link).deliver_now
    rescue => e
      Rollbar.error(e)
      logger.error "Support: Error in email delivery: #{e}"
      Rails.flash[:alert] = I18n.t(params[:message], default: I18n.t("delivery_error"))
    end
  end

end