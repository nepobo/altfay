# frozen_string_literal: true
require 'bigbluebutton_api'

class ApplicationController < ActionController::Base
  include SessionsHelper
  
  before_action :check_subdomain
  before_action :set_locale
  
  protect_from_forgery with: :exception, prepend: true
  
  def admin_access_denied(exception)
    redirect_to dashboard_root_path, alert: exception.message
  end
  
  def check_subdomain
    unless params[:controller] == "refinery/personal_pages"
      return if request.subdomain.blank?
      if params[:controller].include?('refinery')
        redirect_to refinery.url_for(subdomain: nil)
      else 
        redirect_to subdomain: nil
      end    
    end  
  end
  
  # Sets the appropriate locale.
  def set_locale
    if current_user && current_user.language != 'default'
      parsed_locale = current_user.language
      I18n.locale = extract_locale(parsed_locale) || I18n.default_locale
      return
    end
    find_or_set_locale
    #elsif session[:locale].present?
    #  session[:locale]  
    #else
    #  http_accept_language.language_region_compatible_from(I18n.available_locales)
    #end
    #set_current_locale(parsed_locale)                              
  end
  
  #def set_current_locale(parsed_locale)
  #  return if I18n.locale == extract_locale(parsed_locale)
  #  I18n.locale = extract_locale(parsed_locale) || I18n.default_locale
  #  Refinery::I18n.current_locale = I18n.locale
  #  Refinery::I18n.default_frontend_locale = I18n.locale  
  #end
  #helper_method :set_current_locale
  
  def extract_locale(parsed_locale)
    I18n.available_locales.map(&:to_s).include?(parsed_locale) ? parsed_locale : nil
  end
  helper_method :extract_locale
  
  private 
    
    def default_url_options
      { locale: I18n.locale }
    end
end
