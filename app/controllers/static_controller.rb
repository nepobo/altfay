class StaticController < ApplicationController
  skip_before_action :ensure_user_activated?

  # GET /
  def index
    redirect_to(login_path) && return unless current_user
    redirect_to current_user_default_url
  end
  
  def reload_location
    @alert = I18n.t("warn_session_reset")
  end
  
  def agreement
    send_file(
      'public/agreement.pdf',
      filename: 'agreement.pdf',
      disposition: 'inline',
      type: 'application/pdf'
    )
  end
  
  def android_app
    send_file(
      'public/altfay.apk',
      filename: 'altfay.apk',
      disposition: 'attachment'
    )
  end   
end
