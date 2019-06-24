class Dashboard::SmsConfirmationsController < DashboardController
  skip_before_action :ensure_user_activated?, only: :resend_code
  
  def resend_code
    user = User.find_by_phone_number params[:phone]
    sms  = SmsService.new({ user: user,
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
