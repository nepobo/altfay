class Dashboard::SmsConfirmationsController < DashboardController
  skip_before_action :ensure_user_activated?, only: :resend_code
  
  def resend_code
    sms  = SmsService.new({ user: current_user,
                            phone: current_user.phone,
                            action_type: "resend_code" })

    respond_to do |format|
      if sms.perform
        format.json { render json: { message: "Смс отправлена" }, status: :ok }
      else
        format.json { render json:  { message: sms.error_message }, status: :unprocessable_entity }
      end
    end
  end
end
