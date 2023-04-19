class SendActivationEmailJob
  include SuckerPunch::Job

  def perform(user, url)
    begin
      UserMailer.verify_email(user, url).deliver_now
    rescue => e
      Rollbar.error(e)
      logger.error "Support: Error in email delivery: #{e}"
      Rails.flash[:alert] = I18n.t(params[:message], default: I18n.t("delivery_error"))
    end
  end

end