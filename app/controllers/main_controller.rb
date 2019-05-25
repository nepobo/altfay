# frozen_string_literal: true

class MainController < ApplicationController
  # before_action :redirect_to_room
  skip_before_action :ensure_user_activated?

  # GET /
  def index
    redirect_to(room_path(current_user.main_room)) && return if current_user
    redirect_to login_path 
  end
end
