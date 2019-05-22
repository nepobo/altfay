# frozen_string_literal: true

class MainController < ApplicationController
  # before_action :redirect_to_room
  skip_before_filter :ensure_user_activated?

  # GET /
  def index
    redirect_to room_path(current_user.room) if current_user
    redirect_to login_path 
  end
end
