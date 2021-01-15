# frozen_string_literal: true
require 'bigbluebutton_api'
require 'file_type_icon'

class ApplicationController < ActionController::Base
  include SessionsHelper
  include Pundit
  rescue_from Pundit::NotAuthorizedError, with: :user_not_authorized
  
  before_action :check_subdomain
  before_action :ensure_user_logged_in
  before_action :ensure_user_activated?, if: :current_user
  around_action :set_time_zone, if: :current_user
  before_action :set_locale
  
  helper_method :current_user
  helper_method :current_company
  helper_method :personal_page
  helper_method :personal_page_company
  helper_method :current_user_default_url
  helper_method :redirect_back_url
  
  protect_from_forgery with: :exception, prepend: true
  #protect_from_forgery with: :null_session, prepend: true
  rescue_from ActionController::InvalidAuthenticityToken, with: :warn_session_reset
  
  def respond_modal_with(*args, &blk)
    options = args.extract_options!
    options[:responder] = ModalResponder
    respond_with *args, options, &blk
  end
  
  def admin_access_denied(exception)
    redirect_to root_path, alert: exception.message
  end
  
  # Relative root helper (when deploying to subdirectory).
  def relative_root
    Rails.configuration.relative_url_root || ""
  end
  helper_method :relative_root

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
      meeting_logout_url: request.base_url + logout_meeting_path(@meeting),
      meeting_recorded: true,
      #moderator_message: "#{invite_msg}\n\n#{request.base_url + meeting_path(@meeting)}",
      join_via_html5: true
    }
  end
  
  def ensure_user_activated?
    return if current_user.activated?
    redirect_to account_activation_path(current_user)
  end
  
  def ensure_user_logged_in
    return if current_user
    session[:return_to] = request.url
    redirect_to login_path 
  end
  
  def set_time_zone(&block)
    Time.use_zone(current_user.time_zone, &block)
  end
  
  protected
  
  def check_subdomain
    #unless (params[:controller] == "refinery/personal_pages" || 
    #        (params[:controller] == "refinery/pages" && personal_page_company.present?))
    #  return if request.subdomain.blank?
    #  if params[:controller].include?('refinery')
    #    redirect_to refinery.url_for(subdomain: nil)
    #  else 
    #    redirect_to subdomain: nil
    #  end    
    #end  
  end
  
  # Sets the appropriate locale.
  def set_locale
    if current_user && current_user.language != 'default'
      parsed_locale = current_user.language
      ::I18n.locale = extract_locale(parsed_locale) || ::I18n.default_locale
      return
    end
    #find_or_set_locale                             
  end
  
  def current_user
    @current_user ||= ::User.find_by_remember_token(cookies[:remember_token]) if cookies[:remember_token]
  end
  
  def current_company
    @current_company ||= current_user&.company 
  end
  
  def personal_page
    @personal_page ||= ::PersonalPage.find_by_subdomain(request.subdomain)
  end
  
  def personal_page_company
    personal_page&.company
  end
  
  def current_user_default_url
    return path unless current_user
    user = current_user 
    if user.default_company_admin? && user.interface_admin? 
      company_subscriptions_path(user.company)
    elsif user.school_admin? && user.interface_admin? 
      company_contacts_path(user.company)
    elsif user.school_tutor?
      meetings_path
    elsif user.school_pupil?
      meetings_path
    else
      contacts_path  
    end   
  end
  
  def redirect_back_url(fallback_url:)
    referer = request.headers["Referer"]
    redirect_to_referer = referer && URI(referer.to_s).host == request.host
    redirect_to_referer ? referer : fallback_url
  end 
  
  private 
  
  def user_not_authorized(exception)
    policy_name = exception.policy.class.to_s.underscore

    flash[:alert] = I18n.t("not_authorized")
    redirect_to(request.referrer || root_path)
  end
    
  def default_url_options
    { locale: ::I18n.locale }
  end
    
  def extract_locale(parsed_locale)
    ::I18n.available_locales.map(&:to_s).include?(parsed_locale) ? parsed_locale : nil
  end
  
  def warn_session_reset
    Rollbar.error("InvalidAuthenticityToken")
    if request.format == "application/json"
      render json: {session_expired: true}
    elsif request.format == "text/javascript"
      redirect_to reload_location_path
    else
      flash[:alert] = ::I18n.t("warn_session_reset")
      redirect_to root_path
    end  
  end
end
