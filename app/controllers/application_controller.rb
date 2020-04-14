# frozen_string_literal: true
require 'bigbluebutton_api'

class ApplicationController < ActionController::Base
  include SessionsHelper
  
  before_action :check_subdomain
  #around_action :set_time_zone, if: :current_user
  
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
  
  def set_time_zone(&block)
    Time.use_zone(current_user.time_zone, &block)
  end  
end
