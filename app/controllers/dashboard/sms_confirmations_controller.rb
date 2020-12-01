class Dashboard::SmsConfirmationsController < DashboardController
  skip_before_action :ensure_user_logged_in
  skip_before_action :ensure_user_activated?
  
  def resend_code
    user = if params[:phone].present?
      User.find_by_phone_number params[:phone]
    else
      current_user
    end    
    sms  = SmsService.new({ user: user,
                            action_type: "resend_code" })

    respond_to do |format|
      if sms.perform
        format.json { render json: { message: I18n.t("verify.code_has_been_sent") }, status: :ok }
      else
        format.json { render json:  { message: sms.error_message }, status: :unprocessable_entity }
      end
    end
  end
end
