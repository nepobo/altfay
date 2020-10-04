# frozen_string_literal: true
require 'bigbluebutton_api'

class ApplicationController < ActionController::Base
  include SessionsHelper
  include ApplicationHelper
  
  before_action :check_subdomain
  before_action :set_locale
  
  protect_from_forgery with: :exception, prepend: true
  
  def respond_modal_with(*args, &blk)
    options = args.extract_options!
    options[:responder] = ModalResponder
    respond_with *args, options, &blk
  end
  
  def admin_access_denied(exception)
    redirect_to dashboard_root_path, alert: exception.message
  end
  
  def check_subdomain
    unless (params[:controller] == "refinery/personal_pages" || current_company.present?)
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
  end
  
  def extract_locale(parsed_locale)
    I18n.available_locales.map(&:to_s).include?(parsed_locale) ? parsed_locale : nil
  end
  helper_method :extract_locale
  
  private 
    
    def default_url_options
      { locale: I18n.locale }
    end
end
