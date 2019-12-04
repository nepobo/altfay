require 'bigbluebutton_api'

class DashboardController < ApplicationController
  include Pundit
  rescue_from Pundit::NotAuthorizedError, with: :user_not_authorized
  
  before_action :migration_error?
  #before_action :set_locale, if: :current_user
  before_action :ensure_user_logged_in
  before_action :ensure_user_activated?, if: :current_user
  around_action :set_time_zone, if: :current_user
  
  layout 'dashboard/application'
  
  MEETING_NAME_LIMIT = 90
  USER_NAME_LIMIT = 32

  # Show an information page when migration fails and there is a version error.
  def migration_error?
    render :migration_error unless ENV["DB_MIGRATE_FAILED"].blank?
  end

  # Sets the appropriate locale.
  def set_locale
    update_locale(current_user)
  end

  def update_locale(user)
    locale = if user && user.language != 'default'
      user.language
    else
      http_accept_language.language_region_compatible_from(I18n.available_locales)
    end
    I18n.locale = locale == 'ru_RU' ? 'ru' : 'en'
  end

  def meeting_name_limit
    MEETING_NAME_LIMIT
  end
  helper_method :meeting_name_limit

  def user_name_limit
    USER_NAME_LIMIT
  end
  helper_method :user_name_limit

  # Relative root helper (when deploying to subdirectory).
  def relative_root
    Rails.configuration.relative_url_root || ""
  end
  helper_method :relative_root

  # Determines if the BigBlueButton endpoint is configured (or set to default).
  def bigbluebutton_endpoint_default?
    return false if Rails.configuration.loadbalanced_configuration
    Rails.configuration.bigbluebutton_endpoint_default == Rails.configuration.bigbluebutton_endpoint
  end
  helper_method :bigbluebutton_endpoint_default?

  def recording_thumbnails?
    Rails.configuration.recording_thumbnails
  end
  helper_method :recording_thumbnails?

  # Determines if a form field needs the is-invalid class.
  def form_is_invalid?(obj, key)
    'is-invalid' unless obj.errors.messages[key].empty?
  end
  helper_method :form_is_invalid?

  # Default, unconfigured meeting options.
  def default_meeting_options
    #invite_msg = I18n.t("invite_message")
    {
      user_is_moderator: false,
      meeting_logout_url: request.base_url + logout_dashboard_meeting_path(@meeting),
      meeting_recorded: true,
      #moderator_message: "#{invite_msg}\n\n#{request.base_url + dashboard_meeting_path(@meeting)}",
      join_via_html5: true
    }
  end
  
  def ensure_user_activated?
    return if current_user.activated?
    redirect_to dashboard_account_activation_path(current_user)
  end
  
  def ensure_user_logged_in
    return if current_user
    if params[:controller] == "dashboard/rooms" && params[:action] == "show"
      session[:return_to] = request.url
    end
    redirect_to dashboard_login_path 
  end
  
  def set_time_zone(&block)
    Time.use_zone(current_user.time_zone, &block)
  end
  
  private 
  
  def user_not_authorized(exception)
   policy_name = exception.policy.class.to_s.underscore

   flash[:alert] = I18n.t("not_authorized")
   redirect_to(request.referrer || dashboard_root_path)
 end
end
