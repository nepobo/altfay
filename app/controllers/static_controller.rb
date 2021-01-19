class StaticController < ApplicationController
  skip_before_action :ensure_user_logged_in
  skip_before_action :ensure_user_activated?
  
  layout 'application_fullwidth'

  def index
    render layout: 'landing'
  end
  
  def schools
    render layout: 'landing'
  end
  
  def organizations
  end
  
  def about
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
  
  def reload_location
    @alert = I18n.t("warn_session_reset")
  end 

end
