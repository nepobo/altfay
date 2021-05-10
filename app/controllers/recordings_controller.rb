# frozen_string_literal: true

class RecordingsController < ApplicationController
  before_action :find_recording, except: :index
  before_action :verify_ownership, only: [:update, :destroy]

  META_LISTED = "gl-listed"
    
  respond_to :html, :json
  
  def index 
    @recordings = Meeting::Recording.available_for(current_user)
  end
  
  def show
    render layout: 'recording'
  end  
    
  def update 
    meta = {
      "meta_#{META_LISTED}" => (params[:state] == "public"),
      "meta_name" => params[:name]
    }

    res = @meeting.update_recording(@recording_id , meta)

    if res[:updated] 
      flash[:success] = t('updated')
    else 
      flash[:alert] = t('not_updated')
    end         
      
    redirect_to recordings_path
  end

  def destroy
    @meeting.delete_recording(params[:id])
    redirect_to recordings_path
  end

  private

  def find_recording
    @recording = Meeting::Recording.find params[:id]
  end

  def verify_meeting_ownership
    redirect_to recordings_path unless @recording.owned_by?(current_user)
  end
end