class StaticController < ApplicationController
  skip_before_action :ensure_user_logged_in
  skip_before_action :ensure_user_activated?

  def index
    render layout: 'landing'
  end

  def schools
    render layout: 'landing'
  end

  def agreement
    case params[:locale]
      when 'ru'
        send_file(
          'public/agreement.ru.pdf',
          filename: 'agreement.pdf',
          disposition: 'attachment',
          type: 'application/pdf'
        )
      when 'en'
        send_file(
          'public/agreement.en.pdf',
          filename: 'agreement.pdf',
          disposition: 'attachment',
          type: 'application/pdf'
        )
      else
        send_file(
          'public/agreement.en.pdf',
          filename: 'agreement.pdf',
          disposition: 'attachment',
          type: 'application/pdf'
        )
    end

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

  def data_policy
  end

end
