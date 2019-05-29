# frozen_string_literal: true
require 'bigbluebutton_api'

class ApplicationController < ActionController::Base
  include SessionsHelper
  
  protect_from_forgery with: :exception
  
  def admin_access_denied(exception)
    redirect_to dashboard_root_path, alert: exception.message
  end
end
